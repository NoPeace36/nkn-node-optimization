#!/bin/bash
# optimize_vm.sh
# Optimizes VM for NKN Node: swap, logrotate, journalctl limits, old log cleanup

# --- Настройки ---
SWAP_SIZE=1024  # в MB, можеш да смениш на 2048 за 2GB
LOG_DIR="$HOME/nkn/cmd/nknd/Log"
ROTATE_DAYS=7
JOURNAL_MAX_USE=200M
JOURNAL_MAX_AGE=7day

echo "=== [1/4] Setting up ${SWAP_SIZE} MB swap file ==="
if ! swapon --show | grep -q '/swapfile'; then
    sudo fallocate -l ${SWAP_SIZE}M /swapfile
    sudo chmod 600 /swapfile
    sudo mkswap /swapfile
    sudo swapon /swapfile
    echo "/swapfile swap swap defaults 0 0" | sudo tee -a /etc/fstab
    swapon --show
else
    echo "Swap already exists:"
    swapon --show
fi

echo
echo "=== [2/4] Configuring logrotate for NKN logs (${LOG_DIR}) ==="
sudo tee /etc/logrotate.d/nkn-node > /dev/null <<EOF
$LOG_DIR/*.log {
    daily
    rotate $ROTATE_DAYS
    compress
    delaycompress
    missingok
    notifempty
    copytruncate
}
EOF
echo "Logrotate configuration applied for $LOG_DIR"

echo
echo "=== [3/4] Forcing logrotate test ==="
sudo logrotate --force /etc/logrotate.d/nkn-node

echo
echo "=== [4/4] Limiting journalctl logs ==="
sudo mkdir -p /etc/systemd/journald.conf.d
sudo tee /etc/systemd/journald.conf.d/nkn-limit.conf > /dev/null <<EOF
[Journal]
SystemMaxUse=$JOURNAL_MAX_USE
SystemMaxFileSize=50M
MaxRetentionSec=$JOURNAL_MAX_AGE
EOF
sudo systemctl restart systemd-journald

echo
echo "=== [5/4] Cleaning up old archives in $LOG_DIR ==="
find "$LOG_DIR" -type f -name "*.log.*" -mtime +$ROTATE_DAYS -exec rm -f {} \;
echo "Old log archives older than $ROTATE_DAYS days deleted."

echo
echo "=== ✅ Optimization complete! ==="
echo "👉 Swap: ${SWAP_SIZE} MB, active and enabled on reboot."
echo "👉 NKN logs in $LOG_DIR rotate daily, kept $ROTATE_DAYS days and compressed."
echo "👉 Old archives cleaned automatically."
echo "👉 journalctl logs limited to $JOURNAL_MAX_USE and $JOURNAL_MAX_AGE retention."#!/bin/bash
# optimize_vm.sh
# Optimizes VM for NKN Node: swap, logrotate, journalctl limits, old log cleanup

# --- Настройки ---
SWAP_SIZE=1024  # в MB, можеш да смениш на 2048 за 2GB
LOG_DIR="$HOME/nkn/cmd/nknd/Log"
ROTATE_DAYS=7
JOURNAL_MAX_USE=200M
JOURNAL_MAX_AGE=7day

echo "=== [1/4] Setting up ${SWAP_SIZE} MB swap file ==="
if ! swapon --show | grep -q '/swapfile'; then
    sudo fallocate -l ${SWAP_SIZE}M /swapfile
    sudo chmod 600 /swapfile
    sudo mkswap /swapfile
    sudo swapon /swapfile
    echo "/swapfile swap swap defaults 0 0" | sudo tee -a /etc/fstab
    swapon --show
else
    echo "Swap already exists:"
    swapon --show
fi

echo
echo "=== [2/4] Configuring logrotate for NKN logs (${LOG_DIR}) ==="
sudo tee /etc/logrotate.d/nkn-node > /dev/null <<EOF
$LOG_DIR/*.log {
    daily
    rotate $ROTATE_DAYS
    compress
    delaycompress
    missingok
    notifempty
    copytruncate
}
EOF
echo "Logrotate configuration applied for $LOG_DIR"

echo
echo "=== [3/4] Forcing logrotate test ==="
sudo logrotate --force /etc/logrotate.d/nkn-node

echo
echo "=== [4/4] Limiting journalctl logs ==="
sudo mkdir -p /etc/systemd/journald.conf.d
sudo tee /etc/systemd/journald.conf.d/nkn-limit.conf > /dev/null <<EOF
[Journal]
SystemMaxUse=$JOURNAL_MAX_USE
SystemMaxFileSize=50M
MaxRetentionSec=$JOURNAL_MAX_AGE
EOF
sudo systemctl restart systemd-journald

echo
echo "=== [5/4] Cleaning up old archives in $LOG_DIR ==="
find "$LOG_DIR" -type f -name "*.log.*" -mtime +$ROTATE_DAYS -exec rm -f {} \;
echo "Old log archives older than $ROTATE_DAYS days deleted."

echo
echo "=== ✅ Optimization complete! ==="
echo "👉 Swap: ${SWAP_SIZE} MB, active and enabled on reboot."
echo "👉 NKN logs in $LOG_DIR rotate daily, kept $ROTATE_DAYS days and compressed."
echo "👉 Old archives cleaned automatically."
echo "👉 journalctl logs limited to $JOURNAL_MAX_USE and $JOURNAL_MAX_AGE retention."
