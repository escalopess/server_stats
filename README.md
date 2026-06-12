# Server Stats 📊

A lightweight Bash script for Linux systems designed to monitor server performance and retrieve key metrics in real-time directly from the terminal.

https://roadmap.sh/projects/server-stats

## 🚀 Features

The script automatically collects and displays the following system metrics:
* **CPU Usage:** Calculates the current total CPU utilization percentage.
* **Memory Usage:** Displays the percentage of RAM currently in use.
* **Disk Usage:** Reports the used space on the root partition (`/`).
* **Top Processes:** Lists the top 5 resource-consuming processes (sorted by both CPU and memory usage).
* **System Information:** Shows the specific Operating System version (`OS RELEASE`) and system uptime.
* **Security:** Counts the total number of failed login attempts recorded on the system.

## 🛠️ Requirements

* Linux-based Operating System (tested on Ubuntu/Debian).
* **Bash** shell.
* Administrator privileges (`sudo`) required to read the security logs (`auth.log`).

## 📦 Installation and Usage

### 1. Clone the repository
If you want to use this script on any other server, clone this repository by running:
```bash
git clone [https://github.com/escalopess/server_stats.git](https://github.com/escalopess/server_stats.git)
cd server_stats
