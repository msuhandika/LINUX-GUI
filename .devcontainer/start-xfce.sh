#!/bin/bash
set -e

export DISPLAY=:1
export HOME=/home/vscode
export USER=vscode
export LOGNAME=vscode
export XDG_RUNTIME_DIR=/tmp/runtime-vscode

mkdir -p "$XDG_RUNTIME_DIR"
chown vscode:vscode "$XDG_RUNTIME_DIR"
chmod 700 "$XDG_RUNTIME_DIR"

Xvfb :1 -screen 0 1280x800x24 -ac &
sleep 2

su - vscode -c 'DISPLAY=:1 XDG_RUNTIME_DIR=/tmp/runtime-vscode dbus-run-session -- startxfce4' >/tmp/xfce.log 2>/tmp/xfce-error.log &
sleep 5

x11vnc -display :1 -forever -shared -rfbport 5900 -nopw -listen 0.0.0.0 >/tmp/x11vnc.log 2>&1 &
sleep 2

websockify --web=/usr/share/novnc 0.0.0.0:6080 127.0.0.1:5900 >/tmp/novnc.log 2>&1 &

wait
