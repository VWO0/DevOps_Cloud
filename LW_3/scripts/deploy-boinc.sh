#!/bin/bash
set -e

echo "=================================="
echo "   BOINC DEPLOYMENT - LAB 3"
echo "=================================="

echo "[1/4] Оновлення списку пакетів..."
sudo apt-get update

echo "[2/4] Встановлення BOINC Client..."
sudo apt-get install -y boinc-client

echo "[3/4] Налаштування автоматичного запуску..."
sudo systemctl enable boinc-client
sudo systemctl start boinc-client

echo "[4/4] Перевірка результатів..."
echo "BOINC service:"
systemctl is-active boinc-client

echo "BOINC version:"
boinccmd --version

echo "=================================="
echo "   DEPLOYMENT COMPLETED"
echo "=================================="
