#!/bin/bash

set -e

echo "===== Updating system ====="
apt update -y

echo "===== Installing Java (required for Jenkins) ====="
apt install -y fontconfig openjdk-21-jre

echo "===== Creating keyrings directory ====="
mkdir -p /etc/apt/keyrings

echo "===== Adding Jenkins GPG key ====="
wget -O /etc/apt/keyrings/jenkins-keyring.asc \
  https://pkg.jenkins.io/debian-stable/jenkins.io-2026.key

echo "===== Adding Jenkins repository ====="
echo "deb [signed-by=/etc/apt/keyrings/jenkins-keyring.asc] https://pkg.jenkins.io/debian-stable binary/" \
  > /etc/apt/sources.list.d/jenkins.list

echo "===== Updating package list ====="
apt update -y

echo "===== Installing Jenkins ====="
apt install -y jenkins

echo "===== Enabling & Starting Jenkins ====="
systemctl enable jenkins
systemctl start jenkins

echo "===== Checking Jenkins status ====="
systemctl status jenkins --no-pager

echo "===== Jenkins Installation Completed ====="
echo "Access Jenkins at: http://<EC2-PUBLIC-IP>:8080"
echo "Get admin password using:"
echo "cat /var/lib/jenkins/secrets/initialAdminPassword"