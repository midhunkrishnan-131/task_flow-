# Taskflow — Windows Desktop App (Electron)

Your **Taskflow** To-Do & Focus Workspace packaged as a native Windows 10/11 desktop app with:

- **Native Windows Persistence**: Automatically saves tasks and projects to `%APPDATA%\Taskflow\taskflow-data.json`.
- **System Tray & Global Shortcut**: Minimizes cleanly to the Windows system tray; press `Ctrl + Shift + T` from anywhere to summon Taskflow and jump straight into Quick Add.
- **Native Windows Notifications**: Sends Windows desktop toast alerts when a Pomodoro Focus or Break timer completes.
- **Window State Memory**: Remembers window size and position between launches.
- **Installer & Portable `.exe` Targets**: Configured with `electron-builder` to output both an NSIS installer (`Taskflow Setup 1.0.0.exe`) and a standalone portable executable.

## Prerequisites

- [Node.js LTS (v18+)](https://nodejs.org/) installed on Windows 10/11.

## Quick Start on Windows

1. Extract `taskflow-windows-app.zip`.
2. **Run immediately**: Double-click `run-dev.bat` (or run `npm install && npm start` in PowerShell).
3. **Build `.exe` installer**: Double-click `build-windows.bat` (or run `npm run build:win`). Your `.exe` installer and portable `.exe` will appear in the `dist/` folder.
