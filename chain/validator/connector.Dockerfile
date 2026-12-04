FROM rust:slim

WORKDIR /app
COPY ./scripts/connect.sh ./connect.sh

RUN apt-get update && apt-get install -y \
    make \
    git \
    curl \
    protobuf-compiler \
    jq \
    pkg-config \
    libssl-dev \
    ca-certificates \
    cmake \
    build-essential \
    && rm -rf /var/lib/apt/lists/*

RUN ["git", "clone", "-b", "feature/cost-accounted-f1r3node-asi-main-scala", "https://github.com/asi-alliance/asi-chain-client.git"]

WORKDIR /app/asi-chain-client
RUN ["git", "checkout", "--detach", "0b7a1c68fb6f71a9fb44784197f0bc71a6902781"]
RUN ["cargo", "build", "--locked", "--release"]
WORKDIR /app

ENTRYPOINT ["bash", "connect.sh"]