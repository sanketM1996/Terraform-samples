#!/bin/bash
apt update -y
apt install -y docker.io

systemctl start docker
systemctl enable docker

docker run -d \
  --name nexus \
  -p 8081:8081 \
  sonatype/nexus3