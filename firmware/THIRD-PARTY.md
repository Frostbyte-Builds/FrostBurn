# Third-party software in the FrostBurn firmware

The FrostBurn firmware files are built with these open-source projects, each
under its own license (not CC BY 4.0):

| Project | Version | License |
|---|---|---|
| [Arduino core for the ESP32](https://github.com/espressif/arduino-esp32) | 3.3.11 | LGPL 2.1 |
| [ESP-IDF](https://github.com/espressif/esp-idf) (inside the core) | | Apache 2.0, with parts under other open-source licenses |
| [TFT_eSPI](https://github.com/Bodmer/TFT_eSPI) | 2.5.43 | FreeBSD, with parts under MIT |
| [ArduinoJson](https://github.com/bblanchon/ArduinoJson) | 7.4.3 | MIT |
| [Orbitron](https://fonts.google.com/specimen/Orbitron) and [Share Tech Mono](https://fonts.google.com/specimen/Share+Tech+Mono) (splash title, as bitmaps) | | SIL Open Font License 1.1 |

The root certificates built in for uploads are the public certificates of
Let's Encrypt (ISRG), Google Trust Services, GlobalSign and SSL.com.
