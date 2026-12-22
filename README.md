# Lenovo ThinkPad T470 OpenCore EFI — macOS Tahoe 26 (i5-7300U / HD 620)


<img width="2688" height="1512" alt="macos-tahoe-image" src="https://github.com/user-attachments/assets/677f64cb-239a-4be9-93e6-458aab37095a" />



macOS Hackintosh EFI untuk **Lenovo ThinkPad T470 (macOS Tahoe)** menggunakan **OpenCore**.  
SMBIOS: `MacBookPro16,2`

---

## 💻 Spesifikasi Laptop

| Komponen | Detail |
|---|---|
| **Model** | Lenovo ThinkPad T470 (Tahoe) |
| **CPU** | Intel Core i5-7300U (Kaby Lake / Gen 7, 2C/4T, 2.6GHz up to 3.5GHz) |
| **GPU** | Intel HD Graphics 620 (Kaby Lake iGPU) — via WhateverGreen |
| **Display** | Built-in LVDS / eDP panel (Display-30e4-521 kext) |
| **RAM** | Upgradable (DDR4 SO-DIMM) |
| **Storage** | Internal SATA SSD (Boot mandiri dari disk0s1) + USB-C Storage |
| **WiFi** | Intel Wireless — `itlwm` (via HeliPort; `AirportItlwm` nonaktif untuk Tahoe) |
| **Bluetooth** | Intel Bluetooth — `IntelBluetoothFirmware` + `IntelBTPatcher` (`-ibtcompatbeta`) + `BlueToolFixup` |
| **Ethernet** | Intel I219-LM — `IntelMausi` |
| **Audio** | `AppleALC` + `SimpleHDA` (`layout-id = 3`) |
| **Trackpad** | `VoodooPS2Controller` (`VoodooPS2Trackpad` + `VoodooPS2Mouse` + `VoodooInput`) |
| **Keyboard** | `VoodooPS2Controller` (`VoodooPS2Keyboard`) + `BrightnessKeys` |
| **Battery** | `SMCBatteryManager` |
| **USB** | `USBPorts.kext` (Custom mapped Hackintool < 15 port/kontroler, JHL6240 TypeC+Sw) |
| **Light Sensor** | `SMCLightSensor` + `YogaSMC` |
| **Undervolt** | `VoltageShift` |
| **USB Tethering** | `HoRNDIS` (nonaktif by default) |

---

## 🗂️ Struktur EFI

```
EFI/
├── BOOT/
│   └── BOOTx64.efi          # Fallback bootloader
└── OC/
    ├── config.plist          # Konfigurasi utama OpenCore
    ├── ACPI/                 # SSDT custom
    ├── Drivers/              # OpenCore drivers
    ├── Kexts/                # Kernel extensions
    ├── Resources/            # OpenCanopy icons & labels
    └── Tools/                # Utilities (OpenShell, CleanNvram, dll)
```

---

## 🔧 Kexts yang Digunakan

| Kategori | Kext |
|---|---|
| **Core** | Lilu, VirtualSMC |
| **GPU** | WhateverGreen |
| **Audio** | AppleALC, SimpleHDA |
| **WiFi** | `itlwm` (aktif; `AirportItlwm`, `IO80211FamilyLegacy`, `IOSkywalkFamily` nonaktif) |
| **Bluetooth** | `IntelBluetoothFirmware`, `IntelBTPatcher`, `BlueToolFixup` |
| **Ethernet** | `IntelMausi` |
| **Trackpad** | `VoodooPS2Trackpad`, `VoodooPS2Mouse`, `VoodooInput` (`VoodooRMI`, `VoodooSMBus`, `VoodooI2C` nonaktif) |
| **Keyboard** | `VoodooPS2Controller`, `VoodooPS2Keyboard`, `BrightnessKeys` |
| **Battery** | `SMCBatteryManager`, `SMCLightSensor`, `SMCProcessor`, `SMCSuperIO` |
| **NVMe** | `NVMeFix` |
| **USB** | `USBPorts` |
| **CPU Power** | `CPUFriend`, `CPUFriendDataProvider`, `VoltageShift` |
| **Sensor** | `YogaSMC` |
| **USB Tether** | `HoRNDIS` (nonaktif) |
| **Fix** | RTCMemoryFixup, HibernationFixup, RestrictEvents, NoTouchID, AMFIPass |
| **Display** | Display-30e4-521 |

---

## 📋 ACPI / SSDT

| File | Fungsi |
|---|---|
| SSDT-AC | AC adapter |
| SSDT-BATX | Battery extended |
| SSDT-DEVICE | Device injection |
| SSDT-EC | Embedded controller |
| SSDT-GPI0 | GPIO pinning (trackpad) |
| SSDT-GPRW | Fix immediate wake dari sleep |
| SSDT-HWAC | Hardware access control |
| SSDT-INIT | Inisialisasi |
| SSDT-KBRD / SSDT-KBTA | Keyboard |
| SSDT-PNLF | Brightness control |
| SSDT-SLEEP | Sleep/wake fix |
| SSDT-TB3 | Fix hot-plug USB-C / Thunderbolt 3 JHL6240 (RP09) |
| SSDT-UTILS | Utilities |
| SSDT-XHC | USB controller |
| SSDT-YOGASMC | YogaSMC support |

---

## 🚀 Perubahan Terbaru v1.4.0 (2026-12-16)

- ✅ Migrasi *boot* mandiri ke partisi EFI internal (`disk0s1`) dengan dukungan TRIM SSD aktif
- ✅ Pemetaan ulang USB via Hackintool (`USBPorts.kext`) di bawah batas 15 port per kontroler serta konfigurasi `TypeC+Sw` untuk seluruh jalur USB-C `JHL6240` (`HS01`, `HS02`, `SS03`, `SS04`)
- ✅ Penambahan `SSDT-TB3.aml` (injeksi `PCIHotPlug` & `TB3Active` pada `\_SB.PCI0.RP09`) untuk memulihkan *hot-plug* USB-C tanpa restart
- ✅ Optimasi *sleep/wake* (`hibernatemode 0`, `powernap 0`) bebas *instant wake*

---

## 🚀 Perubahan Terbaru (2026-12-02)

- ✅ Update SMBIOS ke **`MacBookPro16,2`** (didukung resmi di macOS Tahoe)
- ✅ Fix **Trackpad** via `VoodooPS2Trackpad` + `VoodooPS2Mouse` + `VoodooInput` (menonaktifkan `VoodooRMI`/`VoodooSMBus` agar tidak konflik)
- ✅ Fix **Bluetooth** di macOS Tahoe dengan `-ibtcompatbeta`, NVRAM `Delete`/`Add` Bluetooth keys, dan membuka seluruh port `HS01`–`HS10` di `USBMap.kext` (`MacBookPro16,2-XHC`)
- ✅ Fix ACPI patch `XHC: _UPC to XUPC` (`TableLength = 0`) agar cocok dengan BIOS T470
- ✅ Set `AppleCpuPmCfgLock = False` (Kaby Lake menggunakan `AppleXcpmCfgLock`)
- ✅ Sertakan `VoltageShift.kext` untuk undervolt Intel Core i5-7300U

---

## ⚙️ SMBIOS

| Field | Value |
|---|---|
| **SystemProductName** | MacBookPro16,2 |
| **SystemMemoryStatus** | Upgradable |

> [!WARNING]
> Jangan gunakan Serial Number / UUID dari repo ini secara langsung. Generate SMBIOS baru menggunakan [GenSMBIOS](https://github.com/corpnewt/GenSMBIOS).

---

## 📥 Cara Pakai

1. Clone repo ini
2. Copy folder `BOOT/` dan `OC/` ke dalam folder `EFI/` pada EFI System Partition (ESP) laptop kamu
3. Generate Serial Number, MLB, dan UUID baru untuk `MacBookPro16,2` menggunakan [GenSMBIOS](https://github.com/corpnewt/GenSMBIOS)
4. Reboot, pilih **Reset NVRAM** di menu OpenCore, lalu boot ke macOS Tahoe
5. Untuk Wi-Fi via `itlwm`, gunakan aplikasi **HeliPort** di macOS

---

*Dibuat dengan ❤️ untuk komunitas Hackintosh Indonesia.*
