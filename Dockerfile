# Stage 1: Build stage
FROM rust:1-slim-bookworm AS builder

WORKDIR /usr/src/zeroclaw

# Install build tools and SSL libraries
RUN apt-get update && apt-get install -y \
    pkg-config \
    libssl-dev \
    build-essential \
    && rm -rf /var/lib/apt/lists/*

# Copy source code and compile release binary
COPY . .
RUN cargo build --release

# Stage 2: Tiny runtime environment
FROM debian:bookworm-slim

WORKDIR /app

# Install runtime dependencies (CA certificates for TLS/API requests)
RUN apt-get update && apt-get install -y \
    ca-certificates \
    libssl3 \
    sqlite3 \
    && rm -rf /var/lib/apt/lists/*

# Copy the compiled binary from the builder stage
COPY --from=builder /usr/src/zeroclaw/target/release/zeroclaw /usr/local/bin/zeroclaw

EXPOSE 8080

CMD ["zeroclaw", "gateway"]
