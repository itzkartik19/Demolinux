# Use an official lightweight Ubuntu image
FROM ubuntu:22.04

# Install some basic tools
RUN apt-get update && \
    apt-get install -y \
        bash \
        coreutils \
        vim \
        curl \
        iputils-ping && \
    rm -rf /var/lib/apt/lists/*

# Set working directory
WORKDIR /app

# Copy shell script
COPY show_basic_commands.sh /usr/local/bin/show_basic_commands.sh

# Make the script executable
RUN chmod +x /usr/local/bin/show_basic_commands.sh

# Run the script when container starts
ENTRYPOINT ["/usr/local/bin/show_basic_commands.sh"]