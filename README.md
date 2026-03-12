# keepBluetoothSpeakersActive

Systemd user service that plays 5 seconds of silence every minute to prevent Bluetooth speakers from going to sleep.

## Problem

Bluetooth speakers auto-sleep after a period of audio inactivity. This is annoying when you want audio to be ready without a 1-2 second wake-up delay.

## Solution

A systemd user timer fires every minute and plays silent audio at full volume through the default PulseAudio/PipeWire sink. No temp files, no audible noise — just enough signal to keep the speaker alive.

## Requirements

- `ffmpeg`
- `pactl` and `paplay` (PulseAudio or PipeWire with PA compatibility layer)
- systemd user session

On Fedora: `sudo dnf install ffmpeg pipewire-utils`

## Install

```bash
bash install.sh
```

## Uninstall

```bash
bash uninstall.sh
```

## Check status

```bash
systemctl --user status keep-speakers-active.timer
systemctl --user list-timers keep-speakers-active.timer
```

## How it works

- `silence.sh` — detects the default sink, sets volume to 100%, pipes ffmpeg-generated silence through `paplay`
- `keep-speakers-active.service` — oneshot service that runs the script
- `keep-speakers-active.timer` — fires 30s after boot, then every 1 minute
- `install.sh` / `uninstall.sh` — copy files into `~/.local/bin` and `~/.config/systemd/user`
