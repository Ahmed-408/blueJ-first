# Base image for GUI apps with noVNC/VNC support
FROM jlesage/baseimage-gui:debian-11

ENV APP_NAME="BlueJ"

# Install JDK and BlueJ
ARG BLUEJ_DEB_URL
RUN set -eux; \
    apt-get update; \
    apt-get install -y --no-install-recommends openjdk-17-jdk wget ca-certificates; \
    wget -O /tmp/bluej.deb "$BLUEJ_DEB_URL"; \
    apt-get install -y /tmp/bluej.deb; \
    rm -f /tmp/bluej.deb; \
    apt-get clean; rm -rf /var/lib/apt/lists/*

# Startup script for BlueJ
RUN printf '#!/bin/sh\nexec /usr/bin/bluej\n' > /startapp.sh && chmod +x /startapp.sh

# Default workspace
ENV HOME="/config"
WORKDIR /config
