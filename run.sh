#!/data/data/com.termux/files/usr/bin/bash
# Quick Test Run Script for Tushar's Agent
# Run this after setup to verify everything works

cd /root/tusharsagent

echo "╔════════════════════════════════════════════════════╗"
echo "║   HEXSTRIKE AI - Quick Test Run                  ║"
echo "║   For: Tushar                                     ║"
echo "╚════════════════════════════════════════════════════╝"
echo

# Check if in Termux
if [ ! -d "/data/data/com.termux/files/home" ]; then
    echo "⚠️  Warning: This script is meant for Termux!"
    echo "Are you running on Android? (y/n)"
    read -r confirm
    if [ "$confirm" != "y" ]; then
        echo "Exiting..."
        exit 1
    fi
fi

# Functions
print_status() {
    echo -e "\033[92m[*]\033[0m $1"
}

print_error() {
    echo -e "\033[91m[!]\033[0m $1"
}

print_info() {
    echo -e "\033[94m[i]\033[0m $1"
}

# 1. Check if HexStrike is installed
print_status "Checking HexStrike installation..."
if [ ! -d "/data/data/com.termux/files/home/hexstrike-ai" ]; then
    print_error "HexStrike not found!"
    echo "Please run setup-termux.sh first:"
    echo "  bash setup-termux.sh"
    exit 1
fi

# 2. Check if wrapper exists
if [ ! -f "/data/data/com.termux/files/home/hexstrike-wrapper.py" ]; then
    print_error "Wrapper script not found!"
    echo "Something went wrong during setup."
    exit 1
fi

# 3. Check if tushar-agent command exists
if command -v tushar-agent &> /dev/null; then
    print_status "tushar-agent command found ✓"
else
    print_error "tushar-agent command not found"
    print_info "Run: chmod +x /data/data/com.termux/files/usr/bin/tushar-agent"
    exit 1
fi

# 4. Start server
print_status "Starting HexStrike server..."
tushar-agent start

sleep 5

# 5. Check if server is running
print_status "Checking server health..."
if tushar-agent status > /dev/null 2>&1; then
    print_status "✓ Server is running!"
else
    print_error "Server health check failed"
    echo "Check logs:"
    echo "  tail -f ~/.tusharsagent/server.log"
    exit 1
fi

# 6. Show server info
echo
print_info "Server Information:"
echo "  URL: http://localhost:8888"
echo "  Health: http://localhost:8888/health"
echo "  Dashboard: Not available (use tushar-agent commands)"
echo

# 7. Quick menu
echo "════════════════════════════════════════════════════"
echo "  Quick Test Options:"
echo "════════════════════════════════════════════════════"
echo "1) Run quick scan on example.com (test target)"
echo "2) List all scans"
echo "3) View server logs"
echo "4) Show server status"
echo "5) Stop server"
echo "6) Interactive menu (tushar-agent)"
echo "7) Exit"
echo

read -p "Select option [1-7]: " choice

case $choice in
    1)
        echo
        print_status "Starting test scan on example.com..."
        tushar-agent scan example.com --wait
        echo
        print_status "Getting report..."
        tushar-agent list
        read -p "Copy the Scan ID and paste here: " scan_id
        if [ -n "$scan_id" ]; then
            tushar-agent report "$scan_id" html
            echo
            print_info "Report saved to: ~/.tusharsagent/reports/"
        fi
        ;;
    2)
        echo
        tushar-agent list
        ;;
    3)
        echo
        tushar-agent logs
        ;;
    4)
        echo
        tushar-agent status
        ;;
    5)
        echo
        tushar-agent stop
        echo "Server stopped."
        ;;
    6)
        echo
        print_info "Launching interactive menu..."
        tushar-agent
        ;;
    7)
        echo
        print_info "Exiting..."
        exit 0
        ;;
    *)
        print_error "Invalid option"
        exit 1
        ;;
esac

echo
print_status "Test run complete!"
echo
echo "Next steps:"
echo "  - Run: tushar-agent"
echo "  - Or: tushar-agent scan your-target.com --wait"
echo
echo "📖 See TUSHARSAGENT_README.md for full documentation"
echo
