# `aq_indoor08` setup

[Logger 8's sketch](../firmware/aq_indoor08/aq_indoor08.ino) is based on `aq_indoor01` and uses the same XIAO ESP32S3 circuit: SPS30, SCD30, DS3231, the XIAO expansion board's OLED and microSD slot, and its buzzer. I2C uses D4/D5, the expansion-board SD chip select uses D2, and the buzzer uses D3. Its cloud ID is `aq_indoor08` and its local address is `aq-indoor08.local`.

This workspace has a unique generated device key in `firmware/aq_indoor08/private_config.h`. The matching `firmware/aq_indoor08/registration.private.sql` was applied to the linked Supabase project on 2026-12-17. Both files are git-ignored. The IITD username was copied from Indoor 1's private config; the Wi-Fi password is entered through Serial Monitor. Keep the private files secure and never reuse Indoor 1's device key.

## Supabase registration

`aq_indoor08` is already registered in the linked project as **Indoor 08**, with SPS30 + SCD30 inventory, CO₂ enabled, and a stored key hash. **Do not run the registration script again** in that project. The database stores only the key hash, so preserve `private_config.h` for future flashes. Do not paste either private file into a public issue or commit it.

To inspect the linked project's registration, run from the repository root with a Supabase CLI login:

```powershell
npx.cmd supabase db query --linked "select device_code, display_name, installed_sensors, co2_enabled from public.devices where device_code = 'aq_indoor08'"
```

For a different Supabase project, register `aq_indoor08` only if that project has no row for the ID. The private registration script refuses to change an existing device.

## Flash and check

Open `firmware/aq_indoor08/aq_indoor08.ino` in Arduino IDE with `private_config.h` beside it. Select **XIAO ESP32S3**, upload, and use Serial Monitor at **115200 baud** to set up Wi-Fi. Check the OLED, sensors, RTC, SD logging, and the local diagnostic page. Once online, visit `#/device/aq_indoor08` in the dashboard; a first successful cloud check-in fills `last_seen`. Cloud check-ins and command polling run every fifteen minutes.
