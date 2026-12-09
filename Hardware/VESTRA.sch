EESchema Schematic File Version 4
LIBS:power
LIBS:device
LIBS:Connector_Generic
EELAYER 29 0
EELAYER END
$Descr A4 11693 8268
Sheet 1 1
Title "VESTRA Controller"
Date "2026-12-03"
Rev "0.1-foundation"
Comp "VESTRA"
Comment1 "ESP32-S3 DevKitC-1 carrier and WS2812B controller"
Comment2 "Verify exact purchased board before PCB release"
Comment3 "Designed; ERC not yet run"
Comment4 "Separate schematic source"
$EndDescr
Text Notes 900 900 0 100 ~ 20
VESTRA ESP32-S3 CONTROLLER
Text Notes 900 1100 0 60 ~ 12
USB host handles computer vision; ESP32 handles controls and lighting.
Text Notes 900 1250 0 60 ~ 12
DISPLAY: existing laptop display or future HDMI/DP monitor driven by HOST PC, not ESP32 PCB.
Text Notes 900 1400 0 60 ~ 12
CAMERA: USB webcam connects to HOST PC for pose estimation and garment rendering.
$Comp
L Connector_Generic:Conn_02x20_Odd_Even J1
U 1 1 1
P 2250 3300
F 0 "J1" H 2300 4517 50  0000 C CNN
F 1 "ESP32-S3-DEVKITC-1_REMOVABLE_MODULE" H 2300 4426 50 0000 C CNN
	1    2250 3300
	1 0 0 -1
$EndComp
$Comp
L Connector_Generic:Conn_01x05 J2
U 1 1 2
P 4600 1700
F 0 "J2" H 4680 1742 50 0000 L CNN
F 1 "ENCODER" H 4680 1651 50 0000 L CNN
	1    4600 1700
	1 0 0 -1
$EndComp
$Comp
L Connector_Generic:Conn_01x06 J3
U 1 1 3
P 4600 3000
F 0 "J3" H 4680 2992 50 0000 L CNN
F 1 "BUTTONS" H 4680 2901 50 0000 L CNN
	1    4600 3000
	1 0 0 -1
$EndComp
$Comp
L Connector_Generic:Conn_01x03 J4
U 1 1 4
P 8200 1800
F 0 "J4" H 8280 1842 50 0000 L CNN
F 1 "WS2812B_OUT" H 8280 1751 50 0000 L CNN
	1    8200 1800
	1 0 0 -1
$EndComp
Text Notes 7600 2500 0 60 ~ 12
J5 PROGRAM: GND / 5V / UART_TXD0 / UART_RXD0 / ESP_EN / ESP_IO0
$Comp
L Connector_Generic:Conn_01x06 J5
U 1 1 10
P 8200 3000
F 0 "J5" H 8280 2992 50 0000 L CNN
F 1 "UART_BOOT_PROGRAM" H 8280 2901 50 0000 L CNN
	1    8200 3000
	1 0 0 -1
$EndComp
$Comp
L 74xx:74AHCT1G125 U2
U 1 1 5
P 7000 1800
F 0 "U2" H 7000 2125 50 0000 C CNN
F 1 "74AHCT1G125" H 7000 2034 50 0000 C CNN
	1    7000 1800
	1 0 0 -1
$EndComp
$Comp
L Device:LED D1
U 1 1 6
P 7000 3300
F 0 "D1" H 6993 3045 50 0000 C CNN
F 1 "STATUS" H 6993 3136 50 0000 C CNN
	1    7000 3300
	-1 0 0 1
$EndComp
$Comp
L Device:R R1
U 1 1 7
P 6500 3300
F 0 "R1" V 6293 3300 50 0000 C CNN
F 1 "1k" V 6384 3300 50 0000 C CNN
	1    6500 3300
	0 1 1 0
$EndComp
$Comp
L Device:C C1
U 1 1 8
P 7600 2400
F 0 "C1" H 7715 2446 50 0000 L CNN
F 1 "1000uF" H 7715 2355 50 0000 L CNN
	1    7600 2400
	1 0 0 -1
$EndComp
$Comp
L Device:C C2
U 1 1 9
P 7000 2400
F 0 "C2" H 7115 2446 50 0000 L CNN
F 1 "100nF" H 7115 2355 50 0000 L CNN
	1    7000 2400
	1 0 0 -1
$EndComp
$Comp
L Device:R R2
U 1 1 10
P 5800 1800
F 0 "R2" V 5593 1800 50 0000 C CNN
F 1 "33R" V 5684 1800 50 0000 C CNN
	1    5800 1800
	0 1 1 0
$EndComp
Text Label 4950 1800 0 50 ~ 0
LED_DATA_3V3
Text Label 7300 1800 0 50 ~ 0
LED_DATA_5V
Text Label 6100 3300 0 50 ~ 0
STATUS_LED
Text Label 7900 1700 2 50 ~ 0
LED_5V
Text Label 7900 1800 2 50 ~ 0
LED_DATA_5V
Text Label 7900 1900 2 50 ~ 0
GND
Text Label 4100 1500 2 50 ~ 0
3V3
Text Label 4100 1600 2 50 ~ 0
GND
Text Label 4100 1700 2 50 ~ 0
ENC_A
Text Label 4100 1800 2 50 ~ 0
ENC_B
Text Label 4100 1900 2 50 ~ 0
ENC_SW
Text Label 4100 2800 2 50 ~ 0
3V3
Text Label 4100 2900 2 50 ~ 0
GND
Text Label 4100 3000 2 50 ~ 0
BTN_1
Text Label 4100 3100 2 50 ~ 0
BTN_2
Text Label 4100 3200 2 50 ~ 0
BTN_3
Text Label 4100 3300 2 50 ~ 0
BTN_4
Text Label 1700 2400 2 50 ~ 0
3V3
Text Label 1700 2500 2 50 ~ 0
GND
Text Label 1700 2600 2 50 ~ 0
5V
Wire Wire Line
	4400 1500 4100 1500
Wire Wire Line
	4400 1600 4100 1600
Wire Wire Line
	4400 1700 4100 1700
Wire Wire Line
	4400 1800 4100 1800
Wire Wire Line
	4400 1900 4100 1900
Wire Wire Line
	4400 2800 4100 2800
Wire Wire Line
	4400 2900 4100 2900
Wire Wire Line
	4400 3000 4100 3000
Wire Wire Line
	4400 3100 4100 3100
Wire Wire Line
	4400 3200 4100 3200
Wire Wire Line
	4400 3300 4100 3300
Wire Wire Line
	4950 1800 5650 1800
Wire Wire Line
	5950 1800 6700 1800
Wire Wire Line
	7300 1800 8000 1800
Wire Wire Line
	8000 1700 7600 1700
Wire Wire Line
	7600 1700 7600 2250
Wire Wire Line
	7600 2550 7600 2700
Wire Wire Line
	7600 2700 7000 2700
Wire Wire Line
	7000 2550 7000 2700
Wire Wire Line
	7000 2250 7000 2100
Wire Wire Line
	7000 1500 7000 1350
Wire Wire Line
	7000 1350 7600 1350
Wire Wire Line
	7600 1350 7600 1700
Wire Wire Line
	8000 1900 7600 1900
Wire Wire Line
	7600 1900 7600 2700
Wire Wire Line
	6350 3300 6100 3300
Wire Wire Line
	6650 3300 6850 3300
Wire Wire Line
	7150 3300 7350 3300
Text Label 7350 3300 0 50 ~ 0
GND
Wire Wire Line
	1700 2400 2050 2400
Wire Wire Line
	1700 2500 2050 2500
Wire Wire Line
	1700 2600 2050 2600
Connection ~ 7600 1700
Connection ~ 7600 2700
Text Notes 6250 1150 0 60 ~ 12
5V level shift for WS2812B data
Text Notes 6200 3750 0 50 ~ 0
D1 is active-high status indicator; verify LED polarity in PCB footprint.
$EndSCHEMATC
