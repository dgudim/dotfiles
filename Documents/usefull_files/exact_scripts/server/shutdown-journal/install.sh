#!/usr/bin/env bash
set -euo pipefail

DEST=/opt/shutdown-journal
SRC_DIR="$(dirname "$(readlink -f "$0")")"

[ "$(id -u)" -eq 0 ] || { echo "Run as root" >&2; exit 1; }
for f in shutdown-journal shutdown-journal.service; do
    [ -f "$SRC_DIR/$f" ] || { echo "$f not found next to install.sh" >&2; exit 1; }
done
[ -x /usr/lib/systemd/systemd-journal-remote ] || { echo "systemd-journal-remote is not installed" >&2; exit 1; }

install -d "$DEST"
install -m 755 "$SRC_DIR/shutdown-journal" "$DEST/shutdown-journal"
install -m 644 "$SRC_DIR/shutdown-journal.service" /etc/systemd/system/shutdown-journal.service
echo "Installed $DEST/shutdown-journal and /etc/systemd/system/shutdown-journal.service"

systemctl daemon-reload
systemctl enable --now shutdown-journal.service
systemctl --no-pager status shutdown-journal.service
