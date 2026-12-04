FROM rust:slim

WORKDIR /bot/src

RUN ["apt", "update"]
RUN ["apt", "upgrade", "--yes"]
RUN ["apt", "install", "--yes", "make", "git", "curl", "protobuf-compiler", "jq", "cmake"]
RUN ["git", "clone", "-b", "feature/cost-accounted-f1r3node-asi-main-scala", "https://github.com/asi-alliance/asi-chain-client.git", "."]
RUN ["git", "checkout", "--detach", "0b7a1c68fb6f71a9fb44784197f0bc71a6902781"]
RUN ["cargo", "build", "--locked"]

COPY ./bot.sh ./deployer.sh

ENTRYPOINT ["bash", "deployer.sh"]
