#!/bin/bash
set -euo pipefail

# Starter installer for Amazon Linux 2023.
# Run with sudo on a fresh EC2 instance.

if ! command -v dnf >/dev/null 2>&1; then
  echo "This starter script expects a dnf-based Linux distribution."
  exit 1
fi

dnf install -y httpd
systemctl enable --now httpd

echo "Apache is installed and running."
