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
4. Choose `3` to quit.

`readings.csv` is created automatically the first time you save a reading.
