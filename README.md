# VESTRA Virtual Mirror

VESTRA is basically a smart mirror project.

It uses a camera to capture you, shows the output on a display, and lets you control stuff using buttons, a rotary knob, and RGB LEDs.

<img width="960" height="720" alt="8897d81c-76fe-428e-9779-38f7913f413c_thumb" src="https://github.com/user-attachments/assets/956fdb53-4955-4f52-87b6-1d0392e0b1fc" />

## How It Works

The project has two main boards:

- **CM4:** the main brain. Runs Linux, camera, software, and display.
- **ESP32 PCB:** handles buttons, encoder, status LED, and WS2812B LEDs.

```text
CM4 HDMI ─────> Display
CM4 USB ──────> Webcam
CM4 USB ──────> ESP32

ESP32:
GPIO4–6  ─────> Rotary encoder
GPIO7–10 ─────> Buttons
GPIO11   ─────> WS2812B LEDs
GPIO12   ─────> Status LED
```

Basically:

```text
CM4 = brain
ESP32 = buttons + lights
Webcam = sees you
Display = shows you
LEDs = makes it look cool
```
<img width="418" height="307" alt="a94078e7-67d6-4f71-951c-493fe7fcaee1_thumb" src="https://github.com/user-attachments/assets/c4753dc3-10e1-4efe-a429-70b6078e1b26" />

**Checkout the CAD here!**

https://cad.onshape.com/documents/1050bd4ccf2c1cb28ac80069/w/8e19e3af528c66a67a0540fc/e/f99486ec469ad4f8596701e8?renderMode=0&uiState=6b25712058b6f01d3903ccb5
<img width="720" height="960" alt="9d5a2c78-bbaf-431e-bece-98447cea267e_thumb" src="https://github.com/user-attachments/assets/8f4305c4-a105-4b68-b8af-2c218fea2c18" />

## Main Parts

- Raspberry Pi Compute Module 4
- CM4 carrier board
- HDMI display
- Logitech C920e webcam
- ESP32-S3-DevKitC-1-N8R8
- Rotary encoder
- Four pushbuttons
- WS2812B LED strip
- 74AHCT1G125 level shifter
- Separate 5 V LED power supply
- Custom VESTRA PCB
- Wooden frame

## GPIO Map

| GPIO | Job |
|---:|---|
| GPIO4 | Encoder A |
| GPIO5 | Encoder B |
| GPIO6 | Encoder press |
| GPIO7 | Button 1 |
| GPIO8 | Button 2 |
| GPIO9 | Button 3 |
| GPIO10 | Button 4 |
| GPIO11 | LED data |
| GPIO12 | Status LED |

## Setup

### 1. CM4

1. Put the CM4 on the carrier.
2. Add the microSD card.
3. Add the heatsink.
4. Connect power.
5. Connect HDMI to the display.
6. Connect the webcam to USB.

### 2. ESP32 PCB

1. Plug the ESP32 module into J1.
2. Connect the encoder to J2.
3. Connect the buttons to J3.
4. Connect the LED strip to J4.
5. Connect CM4 USB to ESP32 USB.
6. Connect the separate 5 V LED supply.

Important:

```text
Do not power the LED strip from ESP32 3V3.
```

Use:

```text
5 V supply ─────> LED strip power
ESP32 GPIO11 ───> level shifter ───> LED data
GND ────────────> common ground
```

## Install Software

```bash
git clone <your-repository-url>
cd VESTRA
```

Install firmware packages:

```bash
cd Hardware/Firmware
pio pkg install
```

Build firmware:

```bash
pio run
```

Install software requirements:

```bash
cd ../../Software
pip3 install -r requirements.txt
```

Keep passwords, Firebase keys, and API keys out of GitHub.

## Flash the ESP32

Connect:

```text
CM4 USB ─────> ESP32 USB
```

Then run:

```bash
cd Hardware/Firmware
pio device list
pio run -t upload
pio device monitor -b 115200
```

The ESP32 controls the buttons, encoder, LEDs, and talks to the CM4.

<img width="678" height="531" alt="388530f6-bbba-4ab6-951c-28515b9e3c50_thumb" src="https://github.com/user-attachments/assets/064a7e95-e490-445f-be34-8fbe3b17bcb9" />

## Backup Flashing

If USB flashing acts weird, use J5 with a **3.3 V USB-UART adapter**.

```text
Adapter TX  ───> J5 RX
Adapter RX  ───> J5 TX
Adapter GND ───> J5 GND
```

For boot mode:

1. Hold `ESP_IO0` low.
2. Pulse `ESP_EN`.
3. Upload firmware.
4. Release `ESP_IO0`.

Do not use 5 V UART. It can damage the ESP32.

## Run the App

```bash
cd Software
python3 main.py
```

The app should:

- Detect the webcam
- Capture the camera feed
- Process the image
- Show it on the display
- Read the ESP32 controls
- Control the LED strip

<img width="716" height="886" alt="5ff37c6b-c6be-44c5-aa24-c647a08c543e_thumb" src="https://github.com/user-attachments/assets/ade36879-894a-4674-aa61-fc3a14f85921" />

## Quick Troubleshooting

### ESP32 not detected

- Try another USB cable.
- Make sure it is a data cable.
- Check the ESP32 is seated properly.
- Run:

```bash
pio device list
dmesg | tail -30
```

### LEDs not working

- Check the separate 5 V supply.
- Check common GND.
- Make sure data goes into `DIN`.
- Check the level shifter.
- Do not use ESP32 3V3 for LED power.

### Buttons not working

- Check J3 wiring.
- Check GPIO7–GPIO10.
- Make sure buttons connect to GND when pressed.
- Check firmware pull-ups.

### Encoder weird

- A → GPIO4
- B → GPIO5
- Press → GPIO6
- Check GND
- Check A/B are not swapped

### Blank display

- Check CM4 power.
- Check HDMI cable.
- Select the correct monitor input.
- Make sure HDMI is connected to the CM4, not the ESP32.

### Camera missing

```bash
ls /dev/video*
v4l2-ctl --list-devices
```

Also check the USB cable and camera permissions.

<img width="720" height="405" alt="dbaaffde-7425-47c0-8a2c-c609a0910c28_thumb" src="https://github.com/user-attachments/assets/a1f509bf-8de7-49b0-8c52-c1e05c549b99" />

## Before Ordering the PCB

Do not rush this part.

- Check the ESP32 footprint.
- Check module orientation.
- Keep copper away from the antenna.
- Use wide LED power tracks.
- Check all connector pins.
- Make sure 3V3, 5 V, and GND are not shorted.
- Run KiCad ERC.
- Run KiCad PCB DRC.
- Fix serious errors before fabrication.

A nice-looking 3D PCB does not automatically mean it works. It can still be electrically cursed.

## Safety

- Use proper power adapters.
- Check polarity.
- Do not connect 5 V UART.
- Do not power LEDs from ESP32 3V3.
- Check for shorts before powering.
- Keep exposed mains wiring away from the project.

## License

Currently for educational and prototype use:)
