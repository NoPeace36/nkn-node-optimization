# NKN Node Optimization

A simple **Bash script** to optimize your NKN Node VM.  
It handles **swap setup**, **log rotation**, **journalctl limits**, and **automatic cleanup of old logs**.

---

## 📥 Installation

Clone this repository and make the script executable:

```bash
git clone https://github.com/NoPeace36/nkn-node-optimization.git
cd nkn-node-optimization
chmod +x optimize_vm.sh

▶️ Usage

Run manually:
./optimize_vm.sh

⏰ Automatic Execution (Cron)

To run the script automatically every month:

crontab -e

Add the line:

0 3 1 * * /home/nopeace/nkn-node-optimization/optimize_vm.sh

This will execute the script on the 1st of every month at 03:00 AM.

✅ What it does

Swap: sets up 1 GB swap if not present.

Logrotate: rotates NKN logs daily, keeps 7 days, compresses old logs.

Journalctl: limits system journal logs to 200 MB and 7 days.

Cleanup: removes old log archives to save disk space.

👨‍💻 Author

Created with ❤️ by NoPeace36
A simple utility for all NKN Node operators.

📜 License

MIT License – free to use, modify, and share.
