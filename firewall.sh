#!/bin/bash

sudo ip netns exec firewall sysctl -w net.ipv4.ip_forward=1

sudo ip netns exec firewall iptables -P FORWARD DROP

sudo ip netns exec firewall iptables -A FORWARD -i fwA -o fwB -p icmp -s 10.10.1.0/24 -d 10.30.1.0/24 -j ACCEPT

sudo ip netns exec firewall iptables -A FORWARD -i fwB -o fwA -m conntrack --ctstate ESTABLISHED,RELATED -j ACCEPT

echo "Firewall configuration commands completed."
