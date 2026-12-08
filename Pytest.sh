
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
uname -a
uptime
sudo -V | grep "Sudo ver"

# Hardware information
echo ""
echo "--- Hardware Information ---"
lscpu
free -h
df

# Network information
echo ""
echo "--- Network Information ---"
ip addr
ip route
ping -c 3 127.0.0.1

echo ""
echo "=================================="
echo "     Information gathering done"
echo "=================================="
