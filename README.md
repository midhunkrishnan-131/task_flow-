# Taskflow — Windows Desktop App (Electron)

**Taskflow** is an offline-first Windows 10/11 desktop productivity workspace built with Electron, combining task & project management, a Pomodoro focus timer, and an integrated expense & budget tracker.

## Features

- **Tasks & Projects**: Organize tasks across custom projects with priorities (`High`, `Medium`, `Low`), due dates, tags, notes, subtasks, and List / Board views.
- **Pomodoro Focus Timer**: Built-in focus & break timer with native Windows toast notifications on completion.
- **Expense Tracker**: Track income and expenses, manage monthly & category budgets, set up recurring entries, and view spending analytics powered by Chart.js.
- **Native Windows Persistence**: Automatically syncs workspace state to `%APPDATA%\Taskflow\taskflow-data.json` and remembers window size/position in `%APPDATA%\Taskflow\window-state.json`.
- **System Tray & Global Shortcut**: Minimizes to the Windows system tray and supports `Ctrl + Shift + T` from anywhere to toggle the window and focus Quick Add.
- **JSON Backup**: Export and import full workspace backups (`.json`) directly from the app.
- **Offline-First**: All UI libraries (Tailwind CSS, Lucide Icons, Chart.js, Canvas Confetti) are vendored locally under `src/vendor/`.

## Prerequisites

- **Windows 10 / 11** (64-bit)
- **[Node.js LTS (v18+)](https://nodejs.org/)**

## Quick Start

### Run in Development

Double-click `run-dev.bat`, or run in PowerShell / Command Prompt:

```powershell
npm install
npm start
```

### Build Windows Installers (`.exe`)

Double-click `build-windows.bat`, or run:

```powershell
# Build both NSIS installer and Portable .exe into dist/
npm run build:win

# Build Portable .exe only
npm run build:portable
```

Outputs are generated in `dist/` (e.g., `Taskflow Setup 1.0.0.exe` and the portable executable).

## Project Structure

```text
├── main.js                   # Electron main process (window, tray, shortcuts, IPC, persistence)
├── preload.js                # Context-isolated preload bridge (window.taskflowDesktop)
├── src/
│   ├── index.html            # Main Taskflow UI, state management, and Electron bridge
│   ├── expense-dashboard.js  # Expense, budget, recurring, and analytics module
│   └── vendor/               # Locally vendored Tailwind, Lucide, Chart.js, and Confetti
├── assets/
│   ├── icon.ico              # Windows application icon
│   └── icon.png              # Tray & window icon
├── run-dev.bat               # Windows quick-launch script
├── build-windows.bat         # Windows installer & portable build script
└── package.json              # App metadata, scripts, and electron-builder config
```

## Data & Security Notes

- Workspace data is stored locally in `%APPDATA%\Taskflow\taskflow-data.json` with no external server or telemetry.
- The Electron renderer runs with `contextIsolation: true` and `nodeIntegration: false`, exposing only `loadState`, `saveState`, `notify`, and `onQuickAdd` via `preload.js`.
- **Backup caution**: Only import `.json` backups from trusted sources.

## License

MIT
