#include <Arduino.h>
#include <Wire.h>
#include "BluetoothSerial.h"
#include <Adafruit_MLX90614.h>
#include <MAX30105.h>
#include "heartRate.h"

// --- PINS & CONFIGURATION ---
#define I2C_SDA 21
#define I2C_SCL 22
#define BLUE_LED_PIN 2

#define FINGER_THRESHOLD 50000

// --- OBJECTS ---
Adafruit_MLX90614 mlx = Adafruit_MLX90614();
MAX30105 particleSensor;
BluetoothSerial SerialBT;

// --- VARIABLES ---
const char APP_NAME[] = "TBC (Therma bio checker)";
unsigned long lastDHTMillis = 0;
const unsigned long DHT_INTERVAL = 2000;

unsigned long lastBeatMillis = 0;
float bpmEMA = 0.0f;
const float EMA_ALPHA = 0.3f;

// --- MEASUREMENT STATE VARIABLES ---
bool isMeasuring = false;               // True when finger is detected and measurement in progress
bool measurementLocked = false;         // True when final result has been sent (waits for finger removal)
unsigned long measurementStartTime = 0; // When measurement started
float tempSum = 0.0f;                   // Accumulated temperature (for averaging)
float bpmSum = 0.0f;                    // Accumulated BPM (for averaging)
int tempCount = 0;                      // Number of temperature readings collected
int bpmCount = 0;                       // Number of BPM readings collected (valid ones)
float finalTemp = 0.0f;                 // Final averaged temperature
int finalBPM = 0;                       // Final averaged BPM
int finalSystolic = 0;                  // Final estimated systolic BP

void setupMAX3010x()
{
    // Initialize Sensor
    // --- CHANGE 1: Used I2C_SPEED_STANDARD (100kHz) instead of FAST ---
    if (!particleSensor.begin(Wire, I2C_SPEED_STANDARD))
    {
        Serial.println("MAX3010x not found. Check wiring/power.");
    }
    else
    {
        Serial.println("MAX3010x Found!");
    }

    // Sensor Setup
    particleSensor.setup();
    particleSensor.setPulseAmplitudeRed(0x0A); // Red LED Low
    particleSensor.setPulseAmplitudeGreen(0);  // Green LED Off
}

void setup()
{
    Serial.begin(115200);

    // 1. Initialize Pins
    Wire.begin(I2C_SDA, I2C_SCL);
    pinMode(BLUE_LED_PIN, OUTPUT);
    digitalWrite(BLUE_LED_PIN, LOW);

    // 2. Initialize Bluetooth
    SerialBT.begin("Health_Monitor_ESP32");

    // 3. Initialize Sensors
    if (!mlx.begin())
    {
        Serial.println("MLX90614 not found. Check wiring/power.");
    }
    else
    {
        Serial.println("MLX90614 Found!");
    }

    setupMAX3010x();

    // --- CHANGE 2: Force I2C Speed to 100kHz at the end ---
    Wire.setClock(100000);
    // ------------------------------------------------------

    Serial.print("App: ");
    Serial.println(APP_NAME);
    Serial.println("System Ready. Waiting for connection...");
}

bool checkForBeatAndUpdateBPM(long irValue)
{
    // 1. NO FINGER DETECTED
    if (irValue < FINGER_THRESHOLD)
    {
        bpmEMA = 0;
        return false;
    }

    // 2. FINGER DETECTED
    if (checkForBeat(irValue))
    {
        unsigned long now = millis();
        if (lastBeatMillis > 0)
        {
            unsigned long delta = now - lastBeatMillis;

            // Valid heart rate range (30-300 BPM)
            if (delta > 200 && delta < 2000)
            {
                float instantBPM = 60.0f / (delta / 1000.0f);

                if (bpmEMA == 0.0f)
                    bpmEMA = instantBPM;
                else
                    bpmEMA = (EMA_ALPHA * instantBPM) + ((1.0f - EMA_ALPHA) * bpmEMA);
            }
        }
        lastBeatMillis = now;
        return true;
    }
    return false;
}

int estimateSystolicFromHR(float hr)
{
    if (hr <= 40.0f)
        return 0;

    int s = (int)round(90.0f + 0.5f * hr);

    // CALIBRATION FIX: Clamp between 105 and 140 to prevent unrealistic values
    if (s < 105)
        s = 105;
    if (s > 140)
        s = 140;

    return s;
}

void loop()
{
    // --- STEP 1: READ HEART RATE (Runs fast) ---
    long irValue = particleSensor.getIR();
    checkForBeatAndUpdateBPM(irValue);

    // --- STEP 2: BLUETOOTH LED STATUS ---
    if (SerialBT.hasClient())
        digitalWrite(BLUE_LED_PIN, HIGH);
    else
        digitalWrite(BLUE_LED_PIN, LOW);

    // --- STEP 3: MEASUREMENT STATE MACHINE ---
    unsigned long now = millis();
    bool fingerDetected = (irValue >= FINGER_THRESHOLD);

    // State: NOT MEASURING, FINGER JUST PLACED
    if (!isMeasuring && !measurementLocked && fingerDetected)
    {
        // Start measurement
        isMeasuring = true;
        measurementStartTime = now;
        tempSum = 0.0f;
        bpmSum = 0.0f;
        tempCount = 0;
        bpmCount = 0;
        finalTemp = 0.0f;
        finalBPM = 0;
        finalSystolic = 0;

        // Send "MEASURING" message
        SerialBT.println("MEASURING");
        Serial.println(">>> MEASUREMENT STARTED");
    }

    // State: FINGER REMOVED (reset)
    if ((isMeasuring || measurementLocked) && !fingerDetected)
    {
        // Reset all states
        isMeasuring = false;
        measurementLocked = false;
        tempSum = 0.0f;
        bpmSum = 0.0f;
        tempCount = 0;
        bpmCount = 0;
        finalTemp = 0.0f;
        finalBPM = 0;
        finalSystolic = 0;

        // Send "RESET" message
        SerialBT.println("RESET");
        Serial.println(">>> MEASUREMENT RESET (Finger removed)");
    }

    // State: MEASURING (collect data every DHT_INTERVAL)
    if (isMeasuring && !measurementLocked && fingerDetected)
    {
        unsigned long elapsedMs = now - measurementStartTime;
        unsigned long elapsedSeconds = elapsedMs / 1000;

        // Check if 10 seconds have passed
        if (elapsedSeconds >= 10)
        {
            // Finalize measurement
            if (tempCount > 0)
            {
                finalTemp = tempSum / tempCount;
            }
            if (bpmCount > 0)
            {
                finalBPM = (int)round(bpmSum / bpmCount);
            }
            finalSystolic = estimateSystolicFromHR((float)finalBPM);

            // Send final result
            char finalOut[64];
            snprintf(finalOut, sizeof(finalOut), "FINAL:%.1f,%d,%d", finalTemp, finalBPM, finalSystolic);
            SerialBT.println(finalOut);
            Serial.print(">>> MEASUREMENT COMPLETE (RESULT LOCKED): ");
            Serial.println(finalOut);

            // Lock the result (wait for finger removal - NO MORE DATA UPDATES)
            isMeasuring = false;
            measurementLocked = true;
        }
        // Collect data during seconds 3-10 (ignoring settling time 0-3)
        else if (elapsedSeconds >= 3 && now - lastDHTMillis >= DHT_INTERVAL)
        {
            lastDHTMillis = now;

            // Read Temp
            float tempC = mlx.readObjectTempC();

            // Read BPM (use current EMA value)
            float currentBPM = bpmEMA;

            // CALIBRATION FIX 1: Apply temperature offset (Skin to Core Body Temperature)
            // If sensor reads skin temp (~30°C), add 5.2°C to estimate core body temp
            float calibratedTemp = tempC;
            if (!isnan(tempC) && tempC >= 30.0f && tempC <= 35.0f)
            {
                calibratedTemp = tempC + 5.2f;
            }

            // CALIBRATION FIX 2: Filter Heart Rate (ignore noise)
            // Only add valid BPMs (between 50 and 140 bpm) to the BPM average
            bool isBPMValid = (currentBPM >= 50.0f && currentBPM <= 140.0f);

            // Accumulate temperature regardless of BPM validity
            if (!isnan(calibratedTemp))
            {
                tempSum += calibratedTemp;
                tempCount++;
            }

            // Accumulate BPM only if valid
            if (isBPMValid)
            {
                bpmSum += currentBPM;
                bpmCount++;
            }

            Serial.print("[Data Point T_count=");
            Serial.print(tempCount);
            Serial.print(" BPM_count=");
            Serial.print(bpmCount);
            Serial.print(" at ");
            Serial.print(elapsedSeconds);
            Serial.print("s] Temp(raw): ");
            Serial.print(tempC);
            Serial.print("°C, Calibrated: ");
            Serial.print(calibratedTemp);
            Serial.print("°C, BPM: ");
            Serial.println(currentBPM);
        }
        // During settling time (0-3 seconds), keep sending "MEASURING"
        else if (elapsedSeconds < 3 && now - lastDHTMillis >= DHT_INTERVAL)
        {
            lastDHTMillis = now;
            SerialBT.println("MEASURING");
        }
    }

    // State: MEASUREMENT LOCKED (result frozen, waiting for finger removal)
    // NO DATA COLLECTION HAPPENS WHILE LOCKED
    if (measurementLocked && fingerDetected)
    {
        // Result is locked and frozen - do nothing until finger is removed
        Serial.println("[LOCKED] Result held - finger still detected");
    }

    // --- STEP 4: DELAY ---
    delay(5); // Brief delay for sensor stability
}