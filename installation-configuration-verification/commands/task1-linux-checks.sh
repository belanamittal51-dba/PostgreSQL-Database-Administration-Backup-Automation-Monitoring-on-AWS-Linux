#!/usr/bin/env bash
# Read-only Linux information checks for Amazon Linux
set -e
cat /etc/os-release
hostname
hostnamectl
hostname -I
ip addr
lscpu
free -h
df -h
lsblk
