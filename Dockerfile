# 1. Use a specific, stable LTS version instead of an unpinned tag
FROM ubuntu:22.04

# 2. Fix multi-line command syntax using backslashes and clear caching flags
RUN apt-get update && apt-get install -y \
    curl \
    && rm -rf /var/lib/apt/lists/*

# 3. Set an explicit working directory (creates the folder automatically)
WORKDIR /scripts

# 4. Copy the script into the working directory
COPY script.sh .

# 5. Explicitly grant execution permissions to prevent runtime failures
RUN chmod +x script.sh

# 6. Execute the script using the optimized absolute path
CMD ["./script.sh"]
