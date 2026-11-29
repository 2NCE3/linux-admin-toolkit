#!/bin/bash

echo "================================"
echo "       NETWORK INFORMATION"
echo "================================"

echo "IP Address:"
ip -brief address

echo ""
echo "Routing Information:"
ip route

echo ""
echo "DNS Information:"
cat /etc/resolv.conf

echo ""
echo "Listening Network Ports:"
ss -tuln

echo "================================"

read -p "Press Enter to return..."
