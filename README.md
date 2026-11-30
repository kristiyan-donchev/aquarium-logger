# Aquarium Logger

A small command-line tool, written in Bash, for logging aquarium water test results and spotting problems early.

## Project Goal

Hobbyists test their tank water for pH, ammonia, nitrite, nitrate, and temperature, but the numbers usually end up on scraps of paper or in memory. Aquarium Logger gives you one place to record each test, warns you when a value is outside a safe range, and shows how your water is changing over time.

## MVP Scope

- Add a reading (pH, ammonia, nitrite, nitrate, temperature) from a simple menu
- Validate input: non-numeric, empty, or negative values are rejected and re-asked
- Save every reading to a CSV file with a timestamp
- Warn when a value is outside a general freshwater community-tank range
- View saved readings in aligned columns

## Roadmap

- [x] MVP: add readings, validate input, save to CSV, safe-range warnings, view readings
- [x] Schedule feature: trend view comparing the latest two readings
- [ ] Trend graphs over time
- [ ] Water-change reminders
- [ ] Saltwater and custom ranges
- [ ] Multiple tanks

## Tech Stack

- Bash
- Standard command-line tools: `read`, `date`, `awk`, `wc`, `head`, `tail`
- CSV file for storage (`readings.csv`)
- Git and GitHub

## Setup and Usage

### Requirements

- A Bash shell: macOS Terminal, Linux, or Git Bash / WSL on Windows
- No extra installs. The script only uses standard tools (`date`, `awk`, `wc`, `head`, `tail`).

### Run it

```bash
git clone https://github.com/kristiyan-donchev/aquarium-logger.git
cd aquarium-logger
bash aquarium.sh
```

### Using it

1. Choose `1` to add a reading. Enter pH, ammonia, nitrite, nitrate, and temperature (F). Invalid input is rejected and you are asked again.
2. The reading is saved to `readings.csv` with a timestamp. If a value is outside the safe freshwater range, you get a warning.
3. Choose `2` to view your saved readings.
4. Choose `3` to see the trend: how the latest reading compares with the one before it.
5. Choose `4` to quit.

`readings.csv` is created automatically the first time you save a reading.

## Video Walkthrough

[Watch the demo and code walkthrough](ADD-VIDEO-LINK-HERE)

## Docs

Planning documents (Eisenhower Matrix and project diagram) are in the [`docs/`](docs/) folder.
