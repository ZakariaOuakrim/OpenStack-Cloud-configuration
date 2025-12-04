# Dockerfile for MicroStack
FROM ubuntu:22.04

# Install dependencies
RUN apt-get update && apt-get install -y \
    snapd \
    sudo \
    curl \
    vim \
    python3 python3-pip

# Enable systemd in container (for snap)
STOPSIGNAL SIGRTMIN+3

# Install MicroStack
RUN snap install microstack --beta

# Initialize MicroStack (once container is running)
# microstack init --auto
