#!/bin/bash
# Script Undervolt Adem & Anti-Throttle untuk ThinkPad T470 (Core i5-7300U)
# Profil Adem & Stabil:
# - CPU Core: -65mV | GPU: -40mV | CPU Cache: -65mV | SA/AI/O/DI/O: 0mV
# - Turbo Boost: Enabled (1)
# - Power Limit: PL1 15W (cegah heat-soak), PL2 20W (burst responsif)

set -e

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
VOLTAGE_SHIFT_BIN=""

for candidate in \
  "/usr/local/bin/voltageshift" \
  "/Library/Application Support/VoltageShift/voltageshift" \
  "$SCRIPT_DIR/voltageshift"; do
  if [ -x "$candidate" ]; then
    VOLTAGE_SHIFT_BIN="$candidate"
    break
  fi
done

if [ -z "$VOLTAGE_SHIFT_BIN" ]; then
  echo "Error: Binary voltageshift tidak ditemukan."
  exit 1
fi

INFO_OUT="$("$VOLTAGE_SHIFT_BIN" info 2>&1 || true)"
if echo "$INFO_OUT" | grep -q "VoltageShift.kext is not running"; then
  echo "Error: VoltageShift.kext belum termuat. Pastikan VoltageShift.kext Enabled=true di EFI lalu restart."
  exit 1
fi

if echo "$INFO_OUT" | grep -q "OC_Locked"; then
  echo "Peringatan: BIOS mengunci kontrol voltage (OC_Locked / Plundervolt lock)."
  echo "Offset voltage tidak bisa diubah oleh OS, hanya Power Limit & Turbo yang diterapkan."
else
  echo "Menerapkan Undervolt adem & stabil (-65mV CPU/Cache, -40mV GPU)..."
  "$VOLTAGE_SHIFT_BIN" offset -65 -40 -65 0 0 0
fi

echo "Mengaktifkan Turbo Boost & Power Limit adem anti-throttle (PL1=15W, PL2=20W)..."
"$VOLTAGE_SHIFT_BIN" turbo 1
"$VOLTAGE_SHIFT_BIN" power 15 20

echo "Status VoltageShift saat ini:"
"$VOLTAGE_SHIFT_BIN" info
