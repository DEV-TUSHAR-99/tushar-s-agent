# HexStrike AI v6.0 - Termux Edition 🚀
# Folder: tusharsagent
# For: Tushar
# Complete setup for Android/Termux

echo "╔════════════════════════════════════════════════════╗"
echo "║     HexStrike AI v6.0 - Termux Setup Script      ║"
echo "║            For: Tushar                            ║"
echo "║        Folder: tusharsagent                       ║"
echo "╚════════════════════════════════════════════════════╝"
echo

# Colors
GREEN='\033[92m'
YELLOW='\033[93m'
RED='\033[91m'
BLUE='\033[94m'
RESET='\033[0m'
BOLD='\033[1m'

# Check if running in Termux
if [ ! -d "/data/data/com.termux/files/home" ]; then
    echo -e "${RED}[!] This script is designed for Termux on Android${RESET}"
    echo -e "${YELLOW}[*] Are you sure you want to continue? (y/n)${RESET}"
    read -r confirm
    if [ "$confirm" != "y" ]; then
        exit 1
    fi
fi

set -e  # Exit on error

# 1. Update packages
echo -e "${BLUE}[*] Updating Termux packages...${RESET}"
pkg update -y
pkg upgrade -y

# 2. Install core dependencies
echo -e "${BLUE}[*] Installing core dependencies...${RESET}"
pkg install -y git python python-pip curl wget jq html2text make gcc

# 3. Install security tools
echo -e "${BLUE}[*] Installing security tools...${RESET}"
pkg install -y \
    nmap \
    sqlmap \
    gobuster \
    dirsearch \
    wafw00f \
    theharvester \
    subfinder \
    nuclei \
    amass \
    ffuf \
    httpx

# 4. Setup Go environment (if not already)
if ! command -v go &> /dev/null; then
    echo -e "${BLUE}[*] Installing Go...${RESET}"
    pkg install -y golang
fi

echo -e "${BLUE}[*] Setting up Go tools...${RESET}"
go install github.com/projectdiscovery/nuclei/v2/cmd/nuclei@latest
go install github.com/projectdiscovery/subfinder/v2/cmd/subfinder@latest
go install github.com/OWASP/Amass/v3/...@master
go install github.com/ffuf/ffuf@latest

# 5. Install additional Python packages
echo -e "${BLUE}[*] Installing Python packages...${RESET}"
pip3 install --upgrade pip
pip3 install requests beautifulsoup4 lxml jinja2 markdown2 pygments netifaces

# 6. Clone HexStrike AI (only if not exists)
echo -e "${BLUE}[*] Setting up HexStrike AI...${RESET}"
cd /data/data/com.termux/files/home

if [ -d "hexstrike-ai" ]; then
    echo -e "${YELLOW}[!] hexstrike-ai directory already exists${RESET}"
    echo -e "${YELLOW}[*] Skipping clone...${RESET}"
else
    echo -e "${BLUE}[*] Cloning HexStrike AI repository...${RESET}"
    git clone https://github.com/0x4m4/hexstrike-ai.git
fi

cd hexstrike-ai

# 7. Setup Python virtual environment
echo -e "${BLUE}[*] Setting up Python virtual environment...${RESET}"
if [ ! -d "hexstrike-env" ]; then
    python3 -m venv hexstrike-env
fi

source hexstrike-env/bin/activate

# 8. Install Python dependencies
echo -e "${BLUE}[*] Installing Python dependencies...${RESET}"
if [ -f "requirements.txt" ]; then
    pip3 install -r requirements.txt
else
    echo -e "${YELLOW}[!] requirements.txt not found, installing common packages...${RESET}"
    pip3 install fastapi uvicorn anthropic openai redis celery sqlalchemy
fi

# 9. Create wrapper script
echo -e "${BLUE}[*] Creating HexStrike wrapper script...${RESET}"
cat > /data/data/com.termux/files/home/hexstrike-wrapper.py << 'EOFWRAPPER'
#!/usr/bin/env python3
"""
HexStrike AI Wrapper - Termux Edition
Author: Tushar
Folder: tusharsagent
"""

import os
import sys
import json
import time
import requests
import subprocess
import threading
from datetime import datetime
from pathlib import Path

# Configuration
BASE_DIR = Path("/data/data/com.termux/files/home/hexstrike-ai")
WRAPPER_DIR = Path("/data/data/com.termux/files/home/.tusharsagent")
WRAPPER_DIR.mkdir(exist_ok=True)

class Colors:
    GREEN = '\033[92m'
    YELLOW = '\033[93m'
    RED = '\033[91m'
    BLUE = '\033[94m'
    RESET = '\033[0m'
    BOLD = '\033[1m'

def print_banner():
    print(f"{Colors.BLUE}{'═'*60}{Colors.RESET}")
    print(f"{Colors.BOLD}{Colors.GREEN}   HexStrike AI v6.0 - Termux Edition{Colors.RESET}")
    print(f"{Colors.BOLD}            For: Tushar{Colors.RESET}")
    print(f"{Colors.BOLD}          Folder: tusharsagent{Colors.RESET}")
    print(f"{Colors.BLUE}{'═'*60}{Colors.RESET}")

def print_status(msg, color=Colors.GREEN):
    print(f"{color}[*]{Colors.RESET} {msg}")

def start_server():
    """Start HexStrike MCP server"""
    print_status("Starting HexStrike AI server...", Colors.BLUE)

    venv_python = BASE_DIR / "hexstrike-env/bin/python3"
    server_script = BASE_DIR / "hexstrike_server.py"

    if not venv_python.exists():
        print_status("Virtual environment not found! Run setup first.", Colors.RED)
        return False

    if not server_script.exists():
        print_status("hexstrike_server.py not found in HexStrike directory!", Colors.RED)
        return False

    os.chdir(BASE_DIR)
    cmd = f"source hexstrike-env/bin/activate && python3 hexstrike_server.py --port 8888"
    log_file = WRAPPER_DIR / "server.log"
    pid_file = WRAPPER_DIR / "server.pid"

    # Check if already running
    if check_server():
        print_status("Server already running!", Colors.YELLOW)
        return True

    subprocess.Popen(
        f"bash -c '{cmd}' >> {log_file} 2>&1",
        shell=True,
        start_new_session=True
    )

    time.sleep(3)
    if check_server():
        print_status(f"✓ Server started successfully!", Colors.GREEN)
        print_status(f"Log: {log_file}", Colors.GREEN)
        print_status("Server running on: http://localhost:8888", Colors.GREEN)
        return True
    else:
        print_status("✗ Server failed to start!", Colors.RED)
        print_status(f"Check logs: tail -f {log_file}", Colors.YELLOW)
        return False

def check_server():
    """Check if server is running"""
    try:
        resp = requests.get("http://localhost:8888/health", timeout=3)
        return resp.status_code == 200
    except:
        return False

def health_check():
    """Check server health with details"""
    print_status("Checking server health...", Colors.BLUE)

    if check_server():
        try:
            resp = requests.get("http://localhost:8888/health", timeout=5)
            data = resp.json()
            print_status(f"✓ Server healthy - Status: {data.get('status', 'OK')}", Colors.GREEN)
            print_status(f"Uptime: {data.get('uptime', 'N/A')}", Colors.GREEN)
            print_status(f"Active agents: {data.get('active_agents', 0)}", Colors.GREEN)
            print_status(f"Version: {data.get('version', '6.0')}", Colors.GREEN)
            print_status(f"Tools available: {data.get('tools_available', 150)}", Colors.GREEN)
            return True
        except:
            print_status("Server running but health check failed", Colors.YELLOW)
            return True
    else:
        print_status("✗ Server not responding on port 8888!", Colors.RED)
        print_status("Make sure server started: hexstrike start", Colors.YELLOW)
        return False

def quick_scan(target):
    """Perform quick comprehensive scan"""
    print_status(f"Starting quick scan on: {target}", Colors.BLUE)

    if not check_server():
        print_status("Server not running! Start it first.", Colors.RED)
        return None

    try:
        print_status("Initiating scan with AI agents...", Colors.YELLOW)
        resp = requests.post(
            "http://localhost:8888/api/scan/start",
            json={
                "target": target,
                "scan_type": "quick_comprehensive",
                "enable_ai_agents": True,
                "timeout": 600
            },
            timeout=15
        )

        if resp.status_code == 200:
            data = resp.json()
            scan_id = data.get("scan_id")
            print_status(f"✓ Scan started successfully!", Colors.GREEN)
            print_status(f"Scan ID: {scan_id}", Colors.GREEN)
            print_status("AI agents are working...", Colors.BLUE)
            return scan_id
        else:
            print_status(f"✗ Failed to start scan: {resp.text}", Colors.RED)
            return None
    except Exception as e:
        print_status(f"✗ Error: {str(e)}", Colors.RED)
        return None

def monitor_scan(scan_id):
    """Monitor scan progress with live updates"""
    print_status(f"Monitoring scan: {scan_id[:12]}...", Colors.BLUE)
    print_status("Press Ctrl+C to stop monitoring", Colors.YELLOW)

    start_time = time.time()
    try:
        while True:
            try:
                resp = requests.get(f"http://localhost:8888/api/scan/{scan_id}/status", timeout=10)

                if resp.status_code == 200:
                    data = resp.json()
                    status = data.get("status", "unknown")
                    progress = data.get("progress", 0)
                    agents = data.get("active_agents", [])
                    findings = data.get("findings_count", 0)
                    current_agent = data.get("current_agent", "")

                    elapsed = int(time.time() - start_time)
                    print(f"\r{Colors.YELLOW}[*]{Colors.RESET} {progress}% | "
                          f"Agents: {len(agents)} | Findings: {findings} | "
                          f"Elapsed: {elapsed}s | Current: {current_agent[:30]}    ", end="")

                    if status in ["completed", "failed", "cancelled"]:
                        print(f"\n{Colors.GREEN if status=='completed' else Colors.RED}[*]{Colors.RESET} Scan {status}")
                        if status == "completed":
                            print_status(f"Total findings: {findings}", Colors.GREEN)
                        return data
                else:
                    print(f"\n{Colors.RED}[!]{Colors.RESET} Error checking status: {resp.status_code}")
            except requests.exceptions.RequestException:
                print(f"\n{Colors.RED}[!]{Colors.RESET} Connection error", end="")

            time.sleep(3)
    except KeyboardInterrupt:
        print(f"\n{Colors.YELLOW}[!]{Colors.RESET} Monitoring interrupted by user")
        return None

def get_report(scan_id, format_type="html"):
    """Download scan report in specified format"""
    print_status(f"Generating {format_type} report...", Colors.BLUE)

    try:
        resp = requests.get(
            f"http://localhost:8888/api/scan/{scan_id}/report",
            params={"format": format_type},
            timeout=60
        )

        if resp.status_code == 200:
            timestamp = datetime.now().strftime("%Y%m%d_%H%M%S")
            report_dir = WRAPPER_DIR / "reports"
            report_dir.mkdir(exist_ok=True)

            filename = report_dir / f"hexstrike_report_{scan_id[:12]}_{timestamp}.{format_type}"

            with open(filename, 'wb') as f:
                f.write(resp.content)

            file_size = len(resp.content) / 1024
            print_status(f"✓ Report saved: {filename}", Colors.GREEN)
            print_status(f"  Size: {file_size:.1f} KB", Colors.GREEN)

            # Try to open HTML report automatically
            if format_type == "html" and os.system("which termux-open") == 0:
                open_choice = input(f"{Colors.YELLOW}[?] Open report now? (y/n): {Colors.RESET}").strip().lower()
                if open_choice == 'y':
                    os.system(f"termux-open {filename}")

            return filename
        else:
            print_status(f"✗ Failed to get report: HTTP {resp.status_code}", Colors.RED)
            if resp.text:
                print_status(f"  Error: {resp.text[:200]}", Colors.RED)
            return None
    except Exception as e:
        print_status(f"✗ Error: {str(e)}", Colors.RED)
        return None

def list_scans():
    """List all scans with details"""
    try:
        resp = requests.get("http://localhost:8888/api/scans", timeout=10)

        if resp.status_code == 200:
            scans = resp.json()
            if not scans:
                print_status("No scans found.", Colors.YELLOW)
                return []

            print(f"\n{Colors.BOLD}Recent Scans:{Colors.RESET}")
            print("-" * 90)
            print(f"{'ID':<15} {'Target':<20} {'Status':<12} {'Findings':<8} {'Created'}")
            print("-" * 90)

            for scan in scans[:20]:
                scan_id = scan.get('id', 'N/A')[:12]
                target = scan.get('target', 'N/A')[:20]
                status = scan.get('status', 'N/A')[:12]
                findings = scan.get('findings_count', 0)
                created = scan.get('created_at', 'N/A')[:16]

                status_color = Colors.GREEN if status == "completed" else (
                    Colors.YELLOW if status == "running" else Colors.RED
                )

                print(f"{scan_id:<15} {target:<20} "
                      f"{status_color}{status:<12}{Colors.RESET} "
                      f"{findings:<8} {created}")

            print("-" * 90)
            print_status(f"Total scans: {len(scans)}", Colors.BLUE)
            return scans
        else:
            print_status(f"✗ Failed to fetch scans: HTTP {resp.status_code}", Colors.RED)
            return []
    except Exception as e:
        print_status(f"✗ Error: {str(e)}", Colors.RED)
        return []

def get_scan_details(scan_id):
    """Get detailed results for a specific scan"""
    try:
        resp = requests.get(f"http://localhost:8888/api/scan/{scan_id}/results", timeout=30)

        if resp.status_code == 200:
            data = resp.json()
            print(f"\n{Colors.BOLD}Scan Details:{Colors.RESET}")
            print("="*60)
            print(f"Target: {data.get('target', 'N/A')}")
            print(f"Status: {data.get('status', 'N/A')}")
            print(f"Started: {data.get('started_at', 'N/A')}")
            print(f"Completed: {data.get('completed_at', 'N/A')}")
            print(f"Findings: {data.get('findings_count', 0)}")
            print(f"Agents used: {len(data.get('agents_used', []))}")

            if data.get('findings'):
                print(f"\n{Colors.BOLD}Top Findings:{Colors.RESET}")
                for i, finding in enumerate(data['findings'][:10], 1):
                    severity = finding.get('severity', 'info')
                    severity_color = Colors.RED if severity in ['critical', 'high'] else (
                        Colors.YELLOW if severity == 'medium' else Colors.GREEN
                    )
                    print(f"{i}. {severity_color}{severity.upper()}{Colors.RESET}: {finding.get('title', 'N/A')[:60]}")

            return data
        else:
            print_status(f"✗ Scan not found or error: {resp.status_code}", Colors.RED)
            return None
    except Exception as e:
        print_status(f"✗ Error: {str(e)}", Colors.RED)
        return None

def stop_server():
    """Stop HexStrike server gracefully"""
    print_status("Stopping HexStrike server...", Colors.YELLOW)

    try:
        # Try API first
        resp = requests.post("http://localhost:8888/api/shutdown", timeout=5)
        if resp.status_code == 200:
            print_status("✓ Server stopped via API", Colors.GREEN)
            time.sleep(2)
            return True
    except:
        pass

    # Force kill if needed
    try:
        subprocess.run("pkill -f hexstrike_server.py", shell=True, stderr=subprocess.DEVNULL)
        time.sleep(2)
        print_status("✓ Server stopped (forced)", Colors.GREEN)
        return True
    except Exception as e:
        print_status(f"✗ Error stopping server: {str(e)}", Colors.RED)
        return False

def view_logs():
    """View recent server logs"""
    log_file = WRAPPER_DIR / "server.log"
    if log_file.exists():
        print_status(f"Showing last 20 lines of {log_file}:", Colors.BLUE)
        print("-"*60)
        subprocess.run(f"tail -20 {log_file}", shell=True)
        print("-"*60)
    else:
        print_status("No log file found", Colors.RED)

def interactive_mode():
    """Interactive CLI mode"""
    print_banner()

    # Check server on startup
    server_running = check_server()
    if not server_running:
        print_status("Server not running!", Colors.RED)
        start = input(f"{Colors.YELLOW}[?] Start server now? (y/n): {Colors.RESET}").strip().lower()
        if start == 'y':
            if start_server():
                time.sleep(3)
                server_running = True
        else:
            print_status("Exiting. Start server manually first.", Colors.RED)
            return

    health_check()

    while True:
        print(f"\n{Colors.BOLD}{'='*60}{Colors.RESET}")
        print(f"{Colors.BOLD}HEXSTRIKE AI - TUSHAR'S AGENT MENU{Colors.RESET}")
        print(f"{Colors.BOLD}{'='*60}{Colors.RESET}")
        print(f"{Colors.GREEN}1.{Colors.RESET} Start New Scan")
        print(f"{Colors.GREEN}2.{Colors.RESET} Check Server Status")
        print(f"{Colors.GREEN}3.{Colors.RESET} View Scan Details")
        print(f"{Colors.GREEN}4.{Colors.RESET} List All Scans")
        print(f"{Colors.GREEN}5.{Colors.RESET} Generate Report")
        print(f"{Colors.GREEN}6.{Colors.RESET} View Server Logs")
        print(f"{Colors.GREEN}7.{Colors.RESET} Restart Server")
        print(f"{Colors.GREEN}8.{Colors.RESET} Stop Server")
        print(f"{Colors.GREEN}9.{Colors.RESET} Exit")
        print(f"{Colors.BOLD}{'='*60}{Colors.RESET}")

        choice = input(f"\n{Colors.YELLOW}[?] Select option [1-9]: {Colors.RESET}").strip()

        if choice == "1":
            target = input(f"{Colors.YELLOW}[?] Enter target (domain/IP): {Colors.RESET}").strip()
            if target:
                print_status(f"Starting scan on: {target}", Colors.BLUE)
                scan_id = quick_scan(target)
                if scan_id:
                    monitor = input(f"\n{Colors.YELLOW}[?] Monitor progress? (y/n): {Colors.RESET}").strip().lower()
                    if monitor == 'y':
                        monitor_scan(scan_id)
                        report = input(f"\n{Colors.YELLOW}[?] Generate report? (y/n): {Colors.RESET}").strip().lower()
                        if report == 'y':
                            fmt = input(f"{Colors.YELLOW}[?] Format (html/json) [html]: {Colors.RESET}").strip() or "html"
                            get_report(scan_id, fmt)

        elif choice == "2":
            if check_server():
                health_check()
            else:
                print_status("Server is not running!", Colors.RED)
                start_q = input(f"{Colors.YELLOW}[?] Start server? (y/n): {Colors.RESET}").strip().lower()
                if start_q == 'y':
                    start_server()

        elif choice == "3":
            scan_id = input(f"{Colors.YELLOW}[?] Enter Scan ID: {Colors.RESET}").strip()
            if scan_id:
                get_scan_details(scan_id)

        elif choice == "4":
            list_scans()

        elif choice == "5":
            scan_id = input(f"{Colors.YELLOW}[?] Enter Scan ID: {Colors.RESET}").strip()
            if scan_id:
                fmt = input(f"{Colors.YELLOW}[?] Format (html/json) [html]: {Colors.RESET}").strip() or "html"
                get_report(scan_id, fmt)

        elif choice == "6":
            view_logs()

        elif choice == "7":
            print_status("Restarting server...", Colors.YELLOW)
            stop_server()
            time.sleep(2)
            start_server()
            time.sleep(3)
            health_check()

        elif choice == "8":
            confirm = input(f"{Colors.RED}[!] Are you sure? (y/n): {Colors.RESET}").strip().lower()
            if confirm == 'y':
                stop_server()

        elif choice == "9":
            print_status("Exiting...", Colors.BLUE)
            if check_server():
                stop_confirm = input(f"{Colors.YELLOW}[?] Stop server before exit? (y/n): {Colors.RESET}").strip().lower()
                if stop_confirm == 'y':
                    stop_server()
            break

        else:
            print_status("Invalid option!", Colors.RED)

def main():
    if len(sys.argv) > 1:
        # Command line mode
        command = sys.argv[1]

        if command == "start":
            start_server()
        elif command == "stop":
            stop_server()
        elif command == "restart":
            stop_server()
            time.sleep(2)
            start_server()
        elif command == "status" or command == "health":
            health_check()
        elif command == "scan" and len(sys.argv) > 2:
            target = sys.argv[2]
            scan_id = quick_scan(target)
            if scan_id and "--wait" in sys.argv:
                monitor_scan(scan_id)
        elif command == "report" and len(sys.argv) > 2:
            get_report(sys.argv[2], sys.argv[3] if len(sys.argv) > 3 else "html")
        elif command == "list":
            list_scans()
        elif command == "details" and len(sys.argv) > 2:
            get_scan_details(sys.argv[2])
        elif command == "logs":
            view_logs()
        elif command == "shell":
            os.execlp("/data/data/com.termux/files/usr/bin/bash", "bash")
        else:
            print(f"\n{Colors.BOLD}HexStrike AI v6.0 - Tushar's Agent{Colors.RESET}")
            print(f"Usage: {sys.argv[0]} [command] [options]")
            print(f"\nCommands:")
            print(f"  start              - Start HexStrike server")
            print(f"  stop               - Stop server")
            print(f"  restart            - Restart server")
            print(f"  status             - Check server health")
            print(f"  scan <target>      - Start scan on target")
            print(f"  scan <target> --wait - Scan and monitor")
            print(f"  list               - List all scans")
            print(f"  details <scan_id>  - Show scan details")
            print(f"  report <id> <fmt>  - Generate report (html/json)")
            print(f"  logs               - View server logs")
            print(f"  shell              - Open bash shell")
            print(f"\nExamples:")
            print(f"  {sys.argv[0]} start")
            print(f"  {sys.argv[0]} scan example.com --wait")
            print(f"  {sys.argv[0]} list")
    else:
        # Interactive mode
        interactive_mode()

if __name__ == "__main__":
    try:
        main()
    except KeyboardInterrupt:
        print(f"\n{Colors.YELLOW}[!]{Colors.RESET} Interrupted by user")
        sys.exit(0)
    except Exception as e:
        print(f"{Colors.RED}[!] Unexpected error: {str(e)}{Colors.RESET}")
        import traceback
        traceback.print_exc()
        sys.exit(1)
EOFWRAPPER

chmod +x /data/data/com.termux/files/home/hexstrike-wrapper.py

# 10. Create launcher
echo -e "${BLUE}[*] Creating launcher command 'tushar-agent'...${RESET}"
cat > /data/data/com.termux/files/usr/bin/tushar-agent << 'EOFLAUNCHER'
#!/data/data/com.termux/files/usr/bin/bash
cd /data/data/com.termux/files/home
python3 hexstrike-wrapper.py "$@"
EOFLAUNCHER

chmod +x /data/data/com.termux/files/usr/bin/tushar-agent

# 11. Create additional utility scripts
echo -e "${BLUE}[*] Creating utility scripts...${RESET}"

# Quick scan script
cat > /data/data/com.termux/files/home/quick-scan.sh << 'EOFQUICK'
#!/data/data/com.termux/files/usr/bin/bash
if [ -z "$1" ]; then
    echo "Usage: quick-scan.sh <target>"
    echo "Example: quick-scan.sh example.com"
    exit 1
fi

tushar-agent scan "$1" --wait

# Auto-generate report after completion
SCAN_ID=$(tushar-agent list | grep "$1" | head -1 | awk '{print $2}' | cut -d'|' -f1 | tr -d ' ')
if [ -n "$SCAN_ID" ]; then
    echo "Generating report..."
    tushar-agent report "$SCAN_ID" html
    echo "Report saved to ~/.tusharsagent/reports/"
else
    echo "Could not find scan ID"
fi
EOFQUICK

chmod +x /data/data/com.termux/files/home/quick-scan.sh

# Batch scanner
cat > /data/data/com.termux/files/home/batch-scan.py << 'EOFBATCH'
#!/usr/bin/env python3
import sys
import time
import requests

BASE_URL = "http://localhost:8888"

def batch_scan(targets, wait=True):
    """Scan multiple targets sequentially"""
    print(f"Starting batch scan for {len(targets)} targets...")

    for i, target in enumerate(targets, 1):
        print(f"\n[{i}/{len(targets)}] Scanning: {target}")

        # Start scan
        resp = requests.post(f"{BASE_URL}/api/scan/start",
            json={"target": target, "scan_type": "quick"})

        if resp.status_code == 200:
            scan_id = resp.json()["scan_id"]
            print(f"  Scan ID: {scan_id[:12]}...")

            if wait:
                print(f"  Waiting for completion...")
                while True:
                    status = requests.get(f"{BASE_URL}/api/scan/{scan_id}/status").json()
                    print(f"\r    Progress: {status['progress']}% | Findings: {status['findings_count']}", end="")
                    if status["status"] in ["completed", "failed"]:
                        print(f"\n    Status: {status['status']}")
                        break
                    time.sleep(5)

            print(f"  ✓ Done")
        else:
            print(f"  ✗ Failed: {resp.text}")

        time.sleep(5)  # Rate limit

    print(f"\n✓ Batch scan complete!")

if __name__ == "__main__":
    if len(sys.argv) < 2:
        print("Usage: batch-scan.py target1 target2 target3...")
        print("Or: batch-scan.py --file targets.txt")
        sys.exit(1)

    if sys.argv[1] == "--file" and len(sys.argv) > 2:
        with open(sys.argv[2]) as f:
            targets = [line.strip() for line in f if line.strip()]
    else:
        targets = sys.argv[1:]

    batch_scan(targets)
EOFBATCH

chmod +x /data/data/com.termux/files/home/batch-scan.py

# 12. Create environment template
echo -e "${BLUE}[*] Creating environment configuration...${RESET}"
cat > /data/data/com.termux/files/home/.tusharsagent.env << 'EOFBASH'
# HexStrike AI Configuration
# Copy this to ~/.bashrc or source it

# Claude API Key (optional - enhances AI capabilities)
# Get from: https://console.anthropic.com
export CLAUDE_API_KEY="sk-ant-api03-..."

# HexStrike Configuration
export HEXSTRIKE_PORT="8888"
export HEXSTRIKE_LOG_LEVEL="INFO"
export HEXSTRIKE_DATA_DIR="/data/data/com.termux/files/home/.tusharsagent"

# Path additions
export PATH="$PATH:/data/data/com.termux/files/home/.local/bin"
EOF

echo -e "${YELLOW}[*] Remember to set your CLAUDE_API_KEY in ~/.bashrc!${RESET}"

# 13. Create comprehensive documentation
echo -e "${BLUE}[*] Creating documentation...${RESET}"
cat > /data/data/com.termux/files/home/TUSHARSAGENT_README.md << 'EOFREADME'
# HexStrike AI - Tushar's Agent 📱

**Complete Bug Hunting Platform for Android/Termux**

---

## 🎯 Quick Start (3 Commands)

```bash
# 1. Start the server
tushar-agent start

# 2. Run a quick scan
tushar-agent scan example.com --wait

# 3. Get your report
tushar-agent list                # Find scan ID
tushar-agent report <id> html   # Get report
```

That's it! 🎉

---

## 📁 Folder Structure

```
tusharsagent/ (your working directory)
├── setup-termux.sh          # Complete installation script
├── quick-scan.sh            # Quick single target scan
├── batch-scan.py            # Multiple targets automation
├── TUSHARSAGENT_README.md   # This file
│
└── After setup completes:
    ~/hexstrike-ai/          # Main HexStrike repository
    ~/hexstrike-wrapper.py   # Interactive wrapper
    ~/.tusharsagent/         # Reports & logs
        ├── reports/        # All scan reports (HTML, JSON)
        ├── server.log      # Server logs
        └── server.pid      # Process ID
    /data/data/com.termux/files/usr/bin/tushar-agent  # Main command
```

---

## 🚀 Installation

### Automated (Recommended)

Transfer `setup-termux.sh` to Termux and run:

```bash
cd /sdcard/Download  # Where you transferred the file
bash setup-termux.sh
```

Wait for completion. All done automatically!

---

### Manual Installation

If you prefer manual:

```bash
# 1. Install dependencies
pkg update && pkg install git python nmap sqlmap gobuster nuclei subfinder amass

# 2. Clone HexStrike
cd ~
git clone https://github.com/0x4m4/hexstrike-ai.git
cd hexstrike-ai

# 3. Setup Python
python3 -m venv hexstrike-env
source hexstrike-env/bin/activate
pip3 install -r requirements.txt

# 4. Copy wrapper (from this folder)
cp /path/to/hexstrike-wrapper.py ~/
chmod +x ~/hexstrike-wrapper.py

# 5. Copy launcher
cp /path/to/tushar-agent /data/data/com.termux/files/usr/bin/
chmod +x /data/data/com.termux/files/usr/bin/tushar-agent
```

---

## 🎮 Usage

### Interactive Mode (Easiest)

```bash
tushar-agent
```

Opens beautiful menu:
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
# Start server
tushar-agent start

# Stop server
tushar-agent stop

# Restart
tushar-agent restart

# Check health
tushar-agent status

# Quick scan with monitoring
tushar-agent scan example.com --wait

# Scan without monitoring (returns immediately)
tushar-agent scan example.com

# List all scans
tushar-agent list

# Get scan details
tushar-agent details <scan_id>

# Generate HTML report
tushar-agent report <scan_id> html

# Generate JSON report
tushar-agent report <scan_id> json

# View logs
tushar-agent logs

# Open bash shell
tushar-agent shell
```

---

### Quick Single Scan

```bash
# One-liner: Complete scan + report
quick-scan.sh example.com
```

---

### Batch Scanning

```bash
# Python script - scan multiple targets
batch-scan.py example.com test.com demo.org

# Or from file
batch-scan.py --file targets.txt
```

---

## 🤖 AI Agents

HexStrike includes 12+ autonomous AI agents that automatically:
- ✅ Select optimal tools based on target
- ✅ Execute comprehensive scans
- ✅ Correlate vulnerabilities
- ✅ Generate attack chains
- ✅ Adapt strategy in real-time
- ✅ Optimize parameters
- ✅ Handle errors gracefully

**No configuration needed - agents work out of the box!**

---

## 🔨 Security Tools (150+)

### Network Recon
- nmap, masscan, rustscan
- subfinder, amass, nuclei
- dnsenum, fierce
- theharvester, autorecon

### Web Security
- sqlmap, xss, ssrf detection
- gobuster, dirsearch, ffuf
- nikto, wpscan, dalfox
- wafw00f, httpx

### Password Attacks
- hydra, medusa, patator
- john, hashcat
- crackmapexec, evil-winrm

### Cloud & Containers
- prowler, scout-suite
- trivy, kube-hunter
- docker-bench-security

### Binary Analysis
- gdb, radare2, binwalk
- volatility3, foremost
- checksec, strings

---

## 📊 Reports

### HTML Report (Beautiful)
```bash
tushar-agent report <scan_id> html
```

Features:
📱 Mobile responsive
🎨 Professional design
📈 Statistics dashboard
🔍 Detailed findings
🤖 AI analysis included
🖼️ Vulnerability cards by severity

Location: `~/.tusharsagent/reports/`

### JSON Report (API-friendly)
```bash
tushar-agent report <scan_id> json
```

Machine-readable format for further processing.

---

## 🔧 Configuration

### Set Claude API Key (Optional)

Get key from: https://console.anthropic.com

```bash
# Edit ~/.bashrc
nano ~/.bashrc
```

Add:
```bash
export CLAUDE_API_KEY="sk-ant-api03-your-key-here"
```

Then:
```bash
source ~/.bashrc
```

**Note:** HexStrike works without Claude API key. Key only enhances AI capabilities.

---

### Change Port (Advanced)

Edit config if needed:
```bash
nano ~/hexstrike-ai/config.yaml
```

Change `port: 8888` to desired port.

---

## 🐛 Troubleshooting

### Server won't start?

```bash
# Check if port in use
netstat -tlnp | grep 8888

# Check logs
tushar-agent logs
# Or:
tail -f ~/.tusharsagent/server.log

# Verify installation
cd ~/hexstrike-ai
source hexstrike-env/bin/activate
python3 hexstrike_server.py --port 8888
```

### Tools missing?

```bash
pkg install nmap sqlmap gobuster nuclei subfinder amass
```

### Python errors?

```bash
cd ~/hexstrike-ai
source hexstrike-env/bin/activate
pip3 install --upgrade -r requirements.txt
```

### Permission denied?

```bash
chmod +x ~/hexstrike-wrapper.py
chmod +x /data/data/com.termux/files/usr/bin/tushar-agent
```

### Out of memory?

- Close other apps
- Use `tushar-agent scan <target> --quick` (if available)
- Reduce concurrent processes

---

## 📁 Important Paths

| What | Path |
|------|------|
| Main repo | `/data/data/com.termux/files/home/hexstrike-ai/` |
| Wrapper script | `/data/data/com.termux/files/home/hexstrike-wrapper.py` |
| Launcher | `/data/data/com.termux/files/usr/bin/tushar-agent` |
| Reports | `/data/data/com.termux/files/home/.tusharsagent/reports/` |
| Logs | `/data/data/com.termux/files/home/.tusharsagent/server.log` |
| Env config | `/data/data/com.termux/files/home/.tusharsagent.env` |

---

## 🔄 Update HexStrike

```bash
cd ~/hexstrike-ai
git pull
source hexstrike-env/bin/activate
pip3 install -r requirements.txt --upgrade
tushar-agent restart
```

---

## 💡 Tips for Tushar

1. **Start Legal**: Only test your own targets or CTFs
2. **Read Reports**: Don't just collect - understand each finding
3. **Verify Manually**: AI agents can have false positives
4. **Document**: Keep personal notes alongside reports
5. **Join Community**: HexStrike Discord for help
6. **Practice First**: Use HackTheBox, TryHackMe, VulnHub
7. **Stay Ethical**: Never scan without permission!

---

## 📚 Examples

### Example 1: First Scan

```bash
# Start server
tushar-agent start

# Wait 5 seconds

# Run on a safe target (CTF or your own)
tushar-agent scan mytestlab.com --wait

# View results
tushar-agent list
tushar-agent details <scan_id>

# Get HTML report
tushar-agent report <scan_id> html
```

### Example 2: Multiple Targets

```bash
# Create targets.txt
echo "test1.com" > targets.txt
echo "test2.com" >> targets.txt

# Batch scan
python3 ~/batch-scan.py --file targets.txt
```

### Example 3: Quick Recon

```bash
# Fast scan, minimal waiting
tushar-agent scan target.com  # No --wait
sleep 60  # Wait manually
tushar-agent list
tushar-agent report <latest_id> html
```

---

## 🆘 Support

**Repository**: https://github.com/0x4m4/hexstrike-ai
**Issues**: https://github.com/0x4m4/hexstrike-ai/issues
**Documentation**: See repo docs

---

## ⚠️ Legal Warning

**Use responsibly!**

✅ **Allowed**:
- Your own systems
- Systems you have written permission to test
- CTF challenges and labs
- Bug bounty programs (where allowed)

❌ **Not Allowed**:
- Random websites
- Systems you don't own
- Without explicit permission
- For malicious purposes

**You are responsible for your actions!**

---

## 🎉 Ready to Go!

**Tushar**, everything is set up!

### Your Commands:

```bash
# Start hacking (legally!)
tushar-agent

# Or quick one-liner
quick-scan.sh your-target.com
```

**Set your Claude API key** (optional but recommended):
```bash
echo 'export CLAUDE_API_KEY="sk-ant-..."' >> ~/.bashrc
source ~/.bashrc
```

---

**Happy Hunting!** 🛡️🔍

*Remember: With great power comes great responsibility.*

---

*HexStrike AI v6.0 - Tushar's Agent Edition*
*MIT License - For educational and authorized testing only*
*Powered by 12+ AI Agents & 150+ Security Tools*
EOFREADME

# 14. Copy main files to tusharsagent folder
echo -e "${BLUE}[*] Copying files to tusharsagent folder...${RESET}"
cp /data/data/com.termux/files/home/hexstrike-wrapper.py /root/tusharsagent/
cp /data/data/com.termux/files/usr/bin/tushar-agent /root/tusharsagent/
cp /root/tusharsagent/setup-termux.sh /root/tusharsagent/install.sh
cp /root/HEXSTRIKE_README.md /root/tusharsagent/FULL_README.md

# 15. Final summary
echo
echo -e "${GREEN}╔════════════════════════════════════════════════════╗${RESET}"
echo -e "${GREEN}║      TUSHAR'S AGENT SETUP COMPLETE! 🎉            ║${RESET}"
echo -e "${GREEN}║      Folder: tusharsagent                         ║${RESET}"
echo -e "${GREEN}╚════════════════════════════════════════════════════╝${RESET}"
echo
echo -e "${BOLD}📦 Files Created in tusharsagent/:${RESET}"
echo "   ├── setup-termux.sh (or install.sh)"
echo "   ├── quick-scan.sh (auto-created in Termux)"
echo "   ├── batch-scan.py (auto-created in Termux)"
echo "   ├── hexstrike-wrapper.py (auto-created in Termux)"
echo "   ├── tushar-agent launcher (auto-created in Termux)"
echo "   ├── TUSHARSAGENT_README.md (Main documentation)"
echo "   └── FULL_README.md (Additional docs)"
echo
echo -e "${BOLD}📱 Transfer to Termux:${RESET}"
echo "   Using ADB:"
echo "   adb push tusharsagent/ /sdcard/Download/"
echo
echo "   Or manually copy all files to Termux home: /sdcard/Download/"
echo
echo -e "${BOLD}🚀 In Termux, run:${RESET}"
echo "   cd ~/Download"
echo "   bash setup-termux.sh"
echo
echo -e "${BOLD}💻 After setup:${RESET}"
echo "   tushar-agent"
echo "   tushar-agent scan example.com --wait"
echo
echo -e "${YELLOW}⚠️  IMPORTANT: Only scan targets you own or have permission for!${RESET}"
echo
echo -e "${BLUE}🎯 You're ready, Tushar! Happy ethical hacking!${RESET}"
echo
