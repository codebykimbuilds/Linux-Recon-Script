
#!/bin/bash

# Linux RECON Script
# Author: Kim Källström
# Applied Script - CS26

echo "=================================="
echo "       LINUX SYSTEM RECON"
echo "=================================="

# User information
echo ""
echo "--- User Information ---"

echo "Current user:"
echo $USER

echo "Users with shell:"
cat /etc/passwd | grep "sh$"

echo "Logged in users:"
w

# System information
echo ""
echo "--- System Information ---"

echo "Kernel:"
uname -a

echo "System uptime:"
uptime

echo "Sudo version:"
sudo -V | grep "Sudo ver"

# Hardware information
echo ""
echo "--- Hardware Information ---"

echo "CPU:"
lscpu | grep "Model name"

echo "Architecture:"
lscpu | grep "^Architecture:"

echo "Number of CPUs:"
lscpu | grep "^CPU(s):"

echo "Memory:"
free -h | grep "Mem:"

echo "Disk space:"
df -h | grep "^/dev/"

# Network information
echo ""
echo "--- Network Information ---"

echo "IPv4 addresses:"
ip addr | grep "inet "

echo "Default gateway:"
ip route | grep "^default"

echo "Loopback test:"
ping -c 3 127.0.0.1

echo ""
echo "=================================="
echo "     Information gathering done"
echo "=================================="
