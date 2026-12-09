#pragma once
// VESTRA protocol is UTF-8 line-oriented over USB serial at 115200 8N1.
// Host commands: ping, status, lights:on, lights:off, brightness:0..255, color:RRGGBB.
// Device events are JSON Lines: {"event":"button_1"}, {"event":"encoder","value":1}, etc.
