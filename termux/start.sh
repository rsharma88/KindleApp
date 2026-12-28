#!/data/data/com.termux/files/usr/bin/sh
# Starts the server when the phone restarts. Copy to ~/.termux/boot/ (needs the Termux:Boot app).
termux-wake-lock
sshd
cd "$HOME/kindle-trmnl" || exit 1
exec python scripts/start_server.py >> "$HOME/kindle-trmnl/boot.log" 2>&1
