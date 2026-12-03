#include <Arduino.h>
#include <Adafruit_NeoPixel.h>
#include "protocol.h"

#ifndef VESTRA_LED_COUNT
#define VESTRA_LED_COUNT 30
#endif

static constexpr uint8_t PIN_ENC_A = 4;
static constexpr uint8_t PIN_ENC_B = 5;
static constexpr uint8_t PIN_ENC_SW = 6;
static constexpr uint8_t PIN_BUTTONS[] = {7, 8, 9, 10};
static constexpr uint8_t PIN_LED_DATA = 11;
static constexpr uint8_t PIN_STATUS = 12;
static constexpr uint32_t DEBOUNCE_MS = 35;

Adafruit_NeoPixel strip(VESTRA_LED_COUNT, PIN_LED_DATA, NEO_GRB + NEO_KHZ800);
uint8_t brightness = 64;
uint32_t ledColor = strip.Color(40, 40, 40);

struct DebouncedInput { uint8_t pin; bool stable; bool lastRaw; uint32_t changedAt; };
DebouncedInput buttons[4];
DebouncedInput encoderSwitch;
int8_t lastEncoded = 0;
int16_t encoderAccum = 0;

void setStatus(bool connected) { digitalWrite(PIN_STATUS, connected ? HIGH : LOW); }
void sendEvent(const String &event, const String &value = "") {
  Serial.print("{\"event\":\""); Serial.print(event); Serial.print("\"");
  if (value.length()) { Serial.print(",\"value\":"); Serial.print(value); }
  Serial.println("}");
}
void renderStrip() { strip.setBrightness(brightness); for (uint16_t i=0;i<strip.numPixels();i++) strip.setPixelColor(i, ledColor); strip.show(); }
void handleCommand(String line) {
  line.trim();
  if (line == "ping") { sendEvent("pong"); return; }
  if (line == "status") { sendEvent("status", String("{\"uptime_ms\":") + millis() + "}"); return; }
  if (line.startsWith("brightness:")) { int value = line.substring(11).toInt(); if (value >= 0 && value <= 255) { brightness=value; renderStrip(); sendEvent("ack", "\"brightness\""); } else sendEvent("error", "\"brightness_range\""); return; }
  if (line.startsWith("color:")) { long rgb = strtol(line.substring(6).c_str(), nullptr, 16); ledColor = strip.Color((rgb>>16)&255, (rgb>>8)&255, rgb&255); renderStrip(); sendEvent("ack", "\"color\""); return; }
  if (line == "lights:on") { brightness = max<uint8_t>(brightness, 32); renderStrip(); sendEvent("ack", "\"lights_on\""); return; }
  if (line == "lights:off") { strip.clear(); strip.show(); sendEvent("ack", "\"lights_off\""); return; }
  sendEvent("error", "\"unknown_command\"");
}
void pollInput(DebouncedInput &input, const char *name) {
  bool raw = digitalRead(input.pin) == LOW;
  if (raw != input.lastRaw) { input.lastRaw = raw; input.changedAt = millis(); }
  if ((millis() - input.changedAt) >= DEBOUNCE_MS && raw != input.stable) { input.stable = raw; if (raw) sendEvent(name); }
}
void setup() {
  Serial.begin(115200); pinMode(PIN_STATUS, OUTPUT); setStatus(false);
  pinMode(PIN_ENC_A, INPUT_PULLUP); pinMode(PIN_ENC_B, INPUT_PULLUP); pinMode(PIN_ENC_SW, INPUT_PULLUP);
  encoderSwitch = {PIN_ENC_SW, false, false, millis()};
  for (uint8_t i=0;i<4;i++) { pinMode(PIN_BUTTONS[i], INPUT_PULLUP); buttons[i] = {PIN_BUTTONS[i], false, false, millis()}; }
  strip.begin(); strip.clear(); strip.show();
  sendEvent("boot", "{\"firmware\":\"0.1.0\",\"protocol\":1}");
}
void loop() {
  setStatus(true);
  while (Serial.available()) { static String line; char c=Serial.read(); if (c=='\n') { handleCommand(line); line=""; } else if (c!='\r' && line.length()<160) line += c; }
  pollInput(encoderSwitch, "encoder_press");
  for (uint8_t i=0;i<4;i++) { String name = String("button_") + (i+1); pollInput(buttons[i], name.c_str()); }
  int encoded = (digitalRead(PIN_ENC_A)<<1) | digitalRead(PIN_ENC_B);
  int sum = (lastEncoded<<2) | encoded;
  if (sum==0b1101 || sum==0b0100 || sum==0b0010 || sum==0b1011) encoderAccum++;
  if (sum==0b1110 || sum==0b0111 || sum==0b0001 || sum==0b1000) encoderAccum--;
  lastEncoded = encoded;
  if (encoderAccum >= 4) { sendEvent("encoder", "1"); encoderAccum=0; }
  if (encoderAccum <= -4) { sendEvent("encoder", "-1"); encoderAccum=0; }
  delay(1);
}
