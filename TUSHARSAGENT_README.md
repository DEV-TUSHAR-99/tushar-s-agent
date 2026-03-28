# HexStrike AI v6.0 - Tushar's Agent 📱

**Complete AI-Powered Bug Hunting Platform for Android/Termux**

---

## 🎯 Quick Start (3 Commands)

```bash
# 1. Start the server
tushar-agent start

# 2. Run a quick scan
tushar-agent scan example.com --wait

# 3. Get your report
tushar-agent list                # Find scan ID
tushar-agent report <id> html   # Get beautiful HTML report
```

That's it! You're hacking! 🎉

---

## 📁 Folder Structure

```
tusharsagent/ (your working directory - /root/tusharsagent/)
├── setup-termux.sh              # Complete installation script
├── install.sh                   # Copy of setup script
├── quick-scan.sh                # Quick single target scan (auto-created)
├── batch-scan.py                # Multiple targets automation (auto-created)
├── hexstrike-wrapper.py         # Interactive wrapper (auto-created)
├── tushar-agent                 # Launcher command (auto-created)
├── TUSHARSAGENT_README.md      # This file (Main documentation)
└── FULL_README.md              # Additional documentation

After setup completes, these are created in Termux:
~/hexstrike-ai/                 # Main HexStrike repository
~/hexstrike-wrapper.py          # Interactive wrapper
~/.tusharsagent/                # Reports & logs
    ├── reports/               # All scan reports (HTML, JSON, PDF)
    ├── server.log             # Server logs
    └── server.pid             # Process ID
/usr/bin/tushar-agent           # Main command (system-wide)
```

---

## 🚀 Installation

### Method 1: Transfer & Run (Easiest)

**Step 1:** Transfer the `tusharsagent` folder to your Android phone

```bash
# From your computer (if connected via ADB):
adb push tusharsagent/ /sdcard/Download/

# Or copy manually to phone storage
```

**Step 2:** Open Termux on your Android phone

**Step 3:** Navigate to the folder and run setup:
```bash
cd ~/Download/tusharsagent
bash setup-termux.sh
```

**Step 4:** Wait for installation (5-10 minutes)

**Step 5:** Set your Claude API key (optional):
```bash
nano ~/.bashrc
# Add: export CLAUDE_API_KEY="sk-ant-api03-..."
source ~/.bashrc
```

**Done!** Start using:
```bash
tushar-agent
```

---

### Method 2: Manual Installation

If you prefer to do step-by-step:

```bash
# 1. Install dependencies
pkg update -y
pkg install -y git python python-pip nmap sqlmap gobuster \
    dirsearch wafw00f subfinder nuclei amass ffuf httpx jq html2text

# 2. Install Go tools
go install github.com/projectdiscovery/nuclei/v2/cmd/nuclei@latest
go install github.com/projectdiscovery/subfinder/v2/cmd/subfinder@latest
go install github.com/OWASP/Amass/v3/...@master

# 3. Clone HexStrike
cd ~
git clone https://github.com/0x4m4/hexstrike-ai.git
cd hexstrike-ai

# 4. Setup Python virtualenv
python3 -m venv hexstrike-env
source hexstrike-env/bin/activate
pip3 install -r requirements.txt

# 5. Copy wrapper script from tusharsagent folder
# (Transfer hexstrike-wrapper.py to Termux first)
cp ~/Download/tusharsagent/hexstrike-wrapper.py ~/
chmod +x ~/hexstrike-wrapper.py

# 6. Install launcher
cp ~/Download/tusharsagent/tushar-agent /data/data/com.termux/files/usr/bin/
chmod +x /data/data/com.termux/files/usr/bin/tushar-agent

# 7. Set CLAUDE_API_KEY (optional)
echo 'export CLAUDE_API_KEY="your-key"' >> ~/.bashrc
source ~/.bashrc

# 8. Start!
tushar-agent
```

---

## 🎮 Usage

### Interactive Mode (Beginner Friendly)

```bash
tushar-agent
```

Opens beautiful menu with numbered options:

```
╔════════════════════════════════════════════════════╗
║   HexStrike AI v6.0 - Termux Edition             ║
╚════════════════════════════════════════════════════╝

1. Start New Scan
2. Check Server Status
3. View Scan Details
4. List All Scans
5. Generate Report
6. View Server Logs
7. Restart Server
8. Stop Server
9. Exit
```

---

### Command Line Mode (Power User)

```bash
# Start the server
tushar-agent start

# Stop the server
tushar-agent stop

# Restart server
tushar-agent restart

# Check server health
tushar-agent status

# Quick scan (runs in background)
tushar-agent scan example.com

# Scan with live monitoring
tushar-agent scan example.com --wait

# List all scans
tushar-agent list

# View detailed results for a scan
tushar-agent details <scan_id>

# Generate HTML report
tushar-agent report <scan_id> html

# Generate JSON report
tushar-agent report <scan_id> json

# View server logs
tushar-agent logs

# Open bash shell (escape to menu)
tushar-agent shell
```

---

### One-Liner Scanning

```bash
# Complete scan + report in one command
tushar-agent scan target.com --wait
# After completion:
tushar-agent list  # Get scan ID
tushar-agent report <id> html
```

---

### Quick Scan Script

File: `quick-scan.sh` (auto-created during setup)

```bash
# Single command: scan + auto-report
./quick-scan.sh example.com
```

---

### Batch Scanning

File: `batch-scan.py` (auto-created during setup)

```bash
# Scan from command line
python3 batch-scan.py example.com test.com demo.org

# Scan from file
python3 batch-scan.py --file targets.txt
```

`targets.txt` format (one target per line):
```
example.com
test.org
demo.net
```

---

## 🤖 AI Agents

HexStrike includes **12+ autonomous AI agents** that work automatically:

| Agent | Purpose |
|-------|---------|
| **IntelligentDecisionEngine** | Smart tool selection & parameter optimization |
| **BugBountyWorkflowManager** | Bug bounty hunting workflows |
| **CTFWorkflowManager** | CTF challenge solving |
| **CVEIntelligenceManager** | CVE analysis & prioritization |
| **AIExploitGenerator** | Automated exploit development |
| **VulnerabilityCorrelator** | Attack chain discovery |
| **TechnologyDetector** | Technology stack identification |
| **RateLimitDetector** | Rate limiting detection & bypass |
| **FailureRecoverySystem** | Error handling & auto-recovery |
| **PerformanceMonitor** | System optimization |
| **ParameterOptimizer** | Context-aware parameter tuning |
| **GracefulDegradation** | Fault-tolerant operation |

**All agents run automatically** - zero configuration needed!

---

## 🔨 Security Tools (150+)

### Network Reconnaissance & Scanning (25+)
```
nmap, masscan, rustscan
amass, subfinder, nuclei
dnsenum, fierce, theharvester
autorecon, enum4linux-ng
```

### Web Application Security (40+)
```
sqlmap, dalfox, wpscan
gobuster, dirsearch, ffuf, dirb
nikto, httpx, katana
arjun, paramspider, wafw00f
```

### Password & Authentication (12+)
```
hydra, medusa, patator
john, hashcat
crackmapexec, evil-winrm
```

### Binary Analysis & Reverse Engineering (25+)
```
gdb, radare2, binwalk
ghidra, volatility3
strings, objdump
foremost, steghide
```

### Cloud & Container Security (20+)
```
prowler, scout-suite, trivy
kube-hunter, kube-bench
docker-bench-security
```

### CTF & Forensics (20+)
```
binwalk, foremost, exiftool
strings, volatility3
```

---

## 📊 Reports

### HTML Report

```bash
tushar-agent report <scan_id> html
```

**Features:**
- 📱 Mobile responsive design
- 🎨 Beautiful gradient UI
- 📈 Statistics dashboard
- 🎯 Vulnerability cards (Critical, High, Medium, Low)
- 🤖 AI analysis integration
- 📋 Raw scan data viewer
- 🇮🇳 Includes vulnerability details & remediation

**Example Screenshot:**
```
┌─────────────────────────────────────┐
│  🛡️ HexStrike Bug Report           │
│  Target: example.com               │
│  Date: 2024-03-28 14:30:22         │
├─────────────────────────────────────┤
│ 📊 Statistics                      │
│   Subdomains: 45                   │
│   Ports: 128                       │
│   Vulns: 23 (3 Critical)           │
├─────────────────────────────────────┤
│ 🤖 AI Analysis                     │
│   SQL Injection detected in...    │
│   Missing security headers...     │
│   Recommended actions...          │
└─────────────────────────────────────┘
```

### JSON Report

```bash
tushar-agent report <scan_id> json
```

**Structure:**
```json
{
  "scan_id": "a1b2c3d4...",
  "target": "example.com",
  "timestamp": "2024-03-28T14:30:22Z",
  "findings": [
    {
      "severity": "critical",
      "title": "SQL Injection",
      "cwe": "CWE-89",
      "description": "...",
      "evidence": "...",
      "remediation": "..."
    }
  ],
  "ai_analysis": "AI analysis text...",
  "tools_used": ["nmap", "sqlmap", "nuclei", ...]
}
```

---

## 🔧 Configuration

### Set Claude API Key (Optional)

**Why set it?** Enhances AI analysis quality. Without it, HexStrike uses local AI models.

```bash
# Edit your .bashrc
nano ~/.bashrc
```

Add this line:
```bash
export CLAUDE_API_KEY="sk-ant-api03-YourActualKeyHere"
```

Then:
```bash
source ~/.bashrc
```

**Get your API key:**
1. Go to https://console.anthropic.com
2. Sign up / Login
3. Create API key
4. Copy and paste above

---

### Change Port (Advanced)

Default: `8888`

Edit config file:
```bash
nano ~/hexstrike-ai/config.yaml
```

Find:
```yaml
server:
  port: 8888
```

Change to desired port (e.g., `9999`).

---

## 🐛 Troubleshooting

### "Server not starting" or "Connection refused"

**Check if port is already in use:**
```bash
netstat -tlnp | grep 8888
```

**Kill existing process:**
```bash
pkill -f hexstrike_server.py
tushar-agent start
```

**Check logs:**
```bash
tushar-agent logs
# Or:
tail -f ~/.tusharsagent/server.log
```

---

### "Module not found" or import errors

```bash
cd ~/hexstrike-ai
source hexstrike-env/bin/activate
pip3 install --upgrade -r requirements.txt
```

---

### Tools not found (nmap: command not found)

```bash
pkg install nmap sqlmap gobuster nuclei subfinder amass
```

Make sure Go tools are in PATH:
```bash
echo 'export PATH=$PATH:~/.local/bin' >> ~/.bashrc
source ~/.bashrc
```

---

### Permission denied

```bash
chmod +x ~/hexstrike-wrapper.py
chmod +x /data/data/com.termux/files/usr/bin/tushar-agent
```

---

### Out of memory / app crashes

Android has limited RAM. Try:

```bash
# Close all other apps
# Use lighter scans
tushar-agent scan <target>  # Without --wait, let it run in background
# Don't run multiple scans simultaneously
```

---

### Can't access server from other apps

Default binds to localhost only. For external access (advanced):

Edit `~/hexstrike-ai/config.yaml`:
```yaml
server:
  host: "0.0.0.0"  # Allow external connections
  port: 8888
```

⚠️ **Only do this on trusted networks!**

---

## 📁 Important Paths

| Item | Location |
|------|----------|
| Main HexStrike repo | `/data/data/com.termux/files/home/hexstrike-ai/` |
| Wrapper script | `/data/data/com.termux/files/home/hexstrike-wrapper.py` |
| Launcher command | `/data/data/com.termux/files/usr/bin/tushar-agent` |
| Reports | `/data/data/com.termux/files/home/.tusharsagent/reports/` |
| Server logs | `/data/data/com.termux/files/home/.tusharsagent/server.log` |
| Configuration | `/data/data/com.termux/files/home/hexstrike-ai/config.yaml` |
| Virtualenv | `/data/data/com.termux/files/home/hexstrike-ai/hexstrike-env/` |

---

## 🔄 Updating HexStrike

```bash
cd ~/hexstrike-ai
git pull
source hexstrike-env/bin/activate
pip3 install -r requirements.txt --upgrade

# Restart server
tushar-agent restart
```

---

## 💡 Pro Tips for Tushar

### 1. Start with CTFs
Practice on legal targets first:
- HackTheBox
- TryHackMe
- VulnHub
- PortSwigger Web Security Academy

### 2. Understand Before Automating
Don't just run scans - read and understand each finding.

### 3. Always Verify Manually
AI agents can false positive. Verify critical findings manually.

### 4. Keep Your Own Notes
```bash
# Create notes directory
mkdir ~/bug-hunting-notes

# After each scan, copy insights
cp ~/.tusharsagent/reports/report_*.html ~/bug-hunting-notes/
```

### 5. Rate Limiting Be Smart
- Don't hammer same target repeatedly
- Wait between scans
- Use --wait flag judiciously

### 6. Storage Management
Reports can get large. Periodically clean:
```bash
# Keep last 10 reports
ls -t ~/.tusharsagent/reports/ | tail -n +11 | xargs rm
```

### 7. Use Terminal Multiplexer
```bash
pkg install tmux
tmux new -s hexstrike
# Run tushar-agent
# Detach: Ctrl+B, then D
# Reattach: tmux attach -t hexstrike
```

---

## 📚 Examples

### Example 1: First Scan (Safe Target)

```bash
# Start server
tushar-agent start

# Wait 5 seconds for initialization

# Scan a CTF or your own test site
tushar-agent scan testphp.vulnweb.com --wait

# Watch live progress:
# Progress: 45% | Agents: 3 | Findings: 7 | Current: VulnerabilityCorrelator

# After completion, view findings:
tushar-agent list
# Copy the scan ID (first column)

# Get details:
tushar-agent details <scan_id>

# Generate HTML report:
tushar-agent report <scan_id> html

# Open in browser:
termux-open ~/.tusharsagent/reports/hexstrike_report_*.html
```

---

### Example 2: Recon Only (Quick)

```bash
# Fast recon without full scan
tushar-agent scan target.com
# Don't use --wait, it runs in background

# Check status after 1 minute:
tushar-agent list

# When completed, get report
tushar-agent report <id> json
```

---

### Example 3: Batch Scan Multiple Targets

```bash
# Create targets file
echo "target1.com" > mytargets.txt
echo "target2.com" >> mytargets.txt
echo "target3.com" >> mytargets.txt

# Run batch scanner (Python)
python3 ~/batch-scan.py --file mytargets.txt

# Or manually:
for target in $(cat mytargets.txt); do
    echo "Scanning $target..."
    tushar-agent scan "$target"
    sleep 30  # Be nice to targets
done
```

---

### Example 4: Continuous Monitoring

```bash
#!/bin/bash
# monitor.sh - Scan multiple targets daily

targets=("example.com" "myapp.test" "lab.hol)

=3600  # Every hour

while true; do
    echo "$(date): Starting scheduled scan"
    python3 ~/batch-scan.py --file ~/targets.txt
    echo "$(date): Scan complete. Next in 1 hour."
    sleep 3600
done
```

Run in background:
```bash
nohup bash ~/monitor.sh > ~/monitor.log 2>&1 &
```

---

### Example 5: API Integration (Custom Scripts)

```python
#!/usr/bin/env python3
# custom-reporter.py

import requests
import json
from datetime import datetime

BASE = "http://localhost:8888"

def export_all_reports():
    """Export all scan reports to a backup folder"""
    scans = requests.get(f"{BASE}/api/scans").json()

    for scan in scans:
        if scan['status'] == 'completed':
            scan_id = scan['id']

            # Get JSON report
            resp = requests.get(f"{BASE}/api/scan/{scan_id}/report?format=json")
            if resp.status_code == 200:
                filename = f"/sdcard/backup/{scan_id}.json"
                with open(filename, 'wb') as f:
                    f.write(resp.content)
                print(f"Saved: {filename}")

if __name__ == "__main__":
    export_all_reports()
```

---

## 🆘 Support & Help

### Getting Help

1. **Check this README** thoroughly - most questions answered here
2. **View logs**:
   ```bash
   tushar-agent logs
   ```
3. **Read error messages carefully** - they usually tell you what's wrong
4. **Check server health**:
   ```bash
   tushar-agent status
   ```
5. **HexStrike Issues**: https://github.com/0x4m4/hexstrike-ai/issues

### Common Issues

| Problem | Solution |
|---------|----------|
| "Server not running" | `tushar-agent start` |
| "Port 8888 in use" | `pkill -f hexstrike_server.py` then start |
| "Module not found" | `pip3 install -r requirements.txt` |
| "Command not found" | Re-login or `source ~/.bashrc` |
| "Out of memory" | Close apps, scan one target at a time |
| "Slow scans" | Android limited - be patient, use WiFi |

---

## ⚠️ Legal & Ethical Guidelines

### ✅ DO:

- Scan **your own** websites/apps
- Scan systems you have **written permission** to test
- Use on **CTF challenges** (HackTheBox, TryHackMe, etc.)
- Participate in **bug bounty programs** (where allowed)
- Test in **controlled lab environments**
- Learn and improve your skills

### ❌ DON'T:

- Scan **random websites** without permission
- Scan **government/military** systems (illegal)
- Scan **financial institutions** without authorization
- Use findings for **malicious purposes**
- **DDOS** targets with aggressive scanning
- **Share exploit details** publicly beforefix

### Remember:

- **You are responsible** for your actions
- **Unauthorized scanning is illegal** in most countries
- **Bug bounty programs** have rules - follow them
- **Responsible disclosure**: Report, don't exploit

---

## 🎓 Learning Path for You, Tushar

### Phase 1: Setup & Familiarization (Day 1)
- [x] Install HexStrike using our script
- [ ] Run your first scan on example.com
- [ ] Read the generated report
- [ ] Understand each finding type

### Phase 2: Tool Mastery (Week 1)
- [ ] Learn nmap basics
- [ ] Understand what SQLMap does
- [ ] Practice with dirsearch/gobuster
- [ ] Learn to interpret scan results

### Phase 3: AI Agent Analysis (Week 2)
- [ ] Run scans with different targets
- [ ] Compare AI analysis with manual
- [ ] Identify false positives/negatives
- [ ] Learn to fine-tune (if possible)

### Phase 4: Real Practice (Week 3+)
- [ ] Join HackTheBox/TryHackMe
- [ ] Complete beginner machines
- [ ] Participate in CTFs
- [ ] Document your findings

### Phase 5: Bug Bounty (Advanced)
- [ ] Create accounts on HackerOne/Bugcrowd
- [ ] Read program rules
- [ ] Start with public programs
- [ ] Submit findings responsibly

---

## 🎉 You're Ready!

**Tushar**, you now have a **professional-grade bug hunting platform** in your pocket!

### Your Workflow:

```
1. tushar-agent start
2. tushar-agent scan target.com --wait
3. tushar-agent details <scan_id>
4. tushar-agent report <scan_id> html
5. Review & learn
```

### What You Have:

✅ 12+ AI agents working autonomously
✅ 150+ security tools at your fingertips
✅ Beautiful reports on Android
✅ Complete CLI control
✅ Zero cost (free & open source)

---

## 📞 Need Help?

**Check order:**
1. Read this README completely
2. Run `tushar-agent logs` to see errors
3. Check `tushar-agent status`
4. Search GitHub issues: https://github.com/0x4m4/hexstrike-ai/issues

**Common questions:**

**Q: Do I need Claude API key?**
A: No! HexStrike works without it. Key just improves AI.

**Q: Can I scan any website?**
A: Only if you own it or have permission. Illegal scanning = jail.

**Q: How long does scan take?**
A: 5-30 minutes depending on target size.

**Q: Can I run multiple scans?**
A: Yes, but each uses resources. One at a time recommended on mobile.

**Q: Where are reports saved?**
A: `~/.tusharsagent/reports/`

---

## 🎯 Final Checklist

Before you start:

- [ ] Setup script has been run ✅
- [ ] Server starts: `tushar-agent start` ✅
- [ ] Health check passes: `tushar-agent status` ✅
- [ ] Claude API key set (optional) ✅
- [ ] Read legal section ✅
- [ ] Have a test target ready (your own or CTF) ✅

**Go!** `tushar-agent` and start your first scan! 🚀

---

*HexStrike AI v6.0 - Tushar's Agent Edition*
*MIT License - Open Source*
*For authorized security testing and education only*
*Setup by Claude for Tushar - March 2025* 🤖