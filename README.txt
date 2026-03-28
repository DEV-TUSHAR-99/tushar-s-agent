═══════════════════════════════════════════════════════════════════
                    TUSHAR'S AGENT - QUICK START
              HexStrike AI v6.0 for Android/Termux
═══════════════════════════════════════════════════════════════════

👤 For: Tushar
📅 Date: 2025-03-28
📦 Folder: tusharsagent

───────────────────────────────────────────────────────────────────
                        📁 FILES INCLUDED
───────────────────────────────────────────────────────────────────

1. setup-termux.sh      - Complete automated installer (37 KB)
2. install.sh           - Same as above (copy)
3. run.sh               - Quick test runner (4.3 KB)
4. TUSHARSAGENT_README.md - Full documentation (20 KB)
5. This file (README.txt) - Quick reference

───────────────────────────────────────────────────────────────────
                      🚀 3-STEP INSTALLATION
───────────────────────────────────────────────────────────────────

STEP 1: TRANSFER TO ANDROID
───────────────────────────
Copy the entire "tusharsagent" folder to your Android phone:

Option A (ADB):
  adb push tusharsagent/ /sdcard/Download/

Option B (USB/File Manager):
  Copy folder to phone's internal storage

Option C (Direct on phone):
  Download from cloud storage (Drive, Dropbox, etc.)

───────────────────────────────────────────────────────────────────

STEP 2: RUN SETUP IN TERMUX
───────────────────────────
Open Termux app on your Android phone:

$ cd ~/Download/tusharsagent
$ bash setup-termux.sh

Wait 5-10 minutes for installation.

Note: You need internet connection (WiFi recommended).

───────────────────────────────────────────────────────────────────

STEP 3: SET API KEY (Optional)
──────────────────────────────
After setup, set your Claude API key for better AI:

$ nano ~/.bashrc

Add this line (get key from https://console.anthropic.com):
  export CLAUDE_API_KEY="sk-ant-api03-..."

Save (Ctrl+X, then Y, then Enter)

Then:
$ source ~/.bashrc

Note: HexStrike works WITHOUT API key. This just improves AI.

───────────────────────────────────────────────────────────────────
                           ✅ DONE!
───────────────────────────────────────────────────────────────────

───────────────────────────────────────────────────────────────────
                          🎮 HOW TO USE
───────────────────────────────────────────────────────────────────

FIRST TIME - RUN SERVER:
────────────────────────
$ tushar-agent start

Wait 3 seconds...

Check health:
$ tushar-agent status

You should see:
✓ Server healthy
Uptime: 3s
Active agents: 12
Tools available: 150

───────────────────────────────────────────────────────────────────

START SCANNING:
───────────────
Option 1: Interactive Menu (Easiest)

$ tushar-agent

Then choose option 1 to start scan.
Follow the menu prompts.

─────────────────────────────

Option 2: Direct Command

$ tushar-agent scan example.com --wait

Watch live progress:
Progress: 45% | Agents: 3 | Findings: 7

Wait for completion (5-15 minutes).

─────────────────────────────

GET REPORTS:
────────────
After scan completes:

$ tushar-agent list

Find your scan ID (first column), copy it:

$ tushar-agent report <scan_id> html

Report saved to: ~/.tusharsagent/reports/

Open it:
$ termux-open ~/.tusharsagent/reports/hexstrike_report_*.html

───────────────────────────────────────────────────────────────────
                      📋 COMMAND CHEATSHEET
───────────────────────────────────────────────────────────────────

SERVER CONTROL:
  tushar-agent start          Start server
  tushar-agent stop           Stop server
  tushar-agent restart        Restart server
  tushar-agent status         Check health
  tushar-agent logs           View server logs

SCANNING:
  tushar-agent scan target.com         Quick scan (background)
  tushar-agent scan target.com --wait Scan with monitoring

REPORTS:
  tushar-agent list                   List all scans
  tushar-agent details <id>           View scan details
  tushar-agent report <id> html       Get HTML report
  tushar-agent report <id> json       Get JSON report

UTILITIES:
  tushar-agent shell      Open bash shell
  tushar-agent            Launch interactive menu

───────────────────────────────────────────────────────────────────
                      🔧 TROUBLESHOOTING
───────────────────────────────────────────────────────────────────

PROBLEM: "command not found: tushar-agent"
SOLUTION: Log out and back in, or run:
  $ source ~/.bashrc

PROBLEM: "Server not starting"
SOLUTION: Check if port 8888 is busy:
  $ netstat -tlnp | grep 8888
  Then: pkill -f hexstrike_server.py

PROBLEM: "Module not found errors"
SOLUTION: Reinstall requirements:
  $ cd ~/hexstrike-ai
  $ source hexstrike-env/bin/activate
  $ pip3 install -r requirements.txt

PROBLEM: "nmap: command not found"
SOLUTION: Install it:
  $ pkg install nmap

PROBLEM: "Out of memory"
SOLUTION: Close other apps. Scan one target at a time.
          Android has limited RAM (4GB+ recommended).

PROBLEM: "Cannot connect to server"
SOLUTION:
  1. Check if server is running: tushar-agent status
  2. Check logs: tushar-agent logs
  3. Restart: tushar-agent restart

───────────────────────────────────────────────────────────────────
                      📁 FILE LOCATIONS
───────────────────────────────────────────────────────────────────

/hexstrike-ai/                Main HexStrike repository
/hexstrike-wrapper.py         Interactive wrapper
/hexstrike-env/               Python virtual environment
/.tusharsagent/               Config & logs folder
  └── reports/                All your scan reports (HTML/JSON)
  └── server.log              Server logs
/usr/bin/tushar-agent         Main launcher command

───────────────────────────────────────────────────────────────────
                      ⚠️  IMPORTANT LEGAL NOTES
───────────────────────────────────────────────────────────────────

✓ ONLY scan:
  - Your own websites/apps
  - Systems with WRITTEN permission
  - CTF challenges (HTB, THM, VulnHub)
  - Bug bounty programs (where allowed)

✗ NEVER scan:
  - Random websites without permission
  - Government/military systems
  - Financial institutions
  - Anything illegally

Remember: You are responsible for your actions!

───────────────────────────────────────────────────────────────────
                      🎯 WHAT YOU GET
───────────────────────────────────────────────────────────────────

✅ 12+ AI Agents (autonomous)
✅ 150+ Security Tools (nmap, sqlmap, nuclei, etc.)
✅ Beautiful HTML Reports (mobile-friendly)
✅ Real-time Monitoring
✅ Full REST API
✅ Zero Cost (all free & open source)

───────────────────────────────────────────────────────────────────
                      📚 NEXT STEPS
───────────────────────────────────────────────────────────────────

1. Read full documentation:
   $ cat ~/TUSHARSAGENT_README.md

2. Run quick test:
   $ tushar-agent scan example.com --wait

3. Practice on CTFs:
   - HackTheBox (easy mode)
   - TryHackMe (beginner rooms)
   - PortSwigger Academy (web security)

4. Join HexStrike Discord (link in repo)

5. Learn OWASP Top 10
   https://owasp.org/www-project-top-ten/

───────────────────────────────────────────────────────────────────
                      🆘 NEED HELP?
───────────────────────────────────────────────────────────────────

1. Check this README
2. Check TUSHARSAGENT_README.md
3. View logs: tushar-agent logs
4. GitHub Issues:
   https://github.com/0x4m4/hexstrike-ai/issues

───────────────────────────────────────────────────────────────────
                      🎉 LET'S GO, TUSHAR!
───────────────────────────────────────────────────────────────────

Your pocket-sized professional bug hunting platform is ready!

Start now:
  $ tushar-agent

Happy ethical hacking! 🛡️🔍

Remember:
  ↓ Scan only authorized targets
  ↓ Learn from each finding
  ↓ Verify everything manually
  ↓ Share knowledge responsibly

═══════════════════════════════════════════════════════════════════
          Setup by Claude (Anthropic) for Tushar 🤖
          HexStrike AI v6.0 - MIT License
═══════════════════════════════════════════════════════════════════
