FROM rust:slim

WORKDIR /deployer

RUN ["apt", "update"]
RUN ["apt", "upgrade", "--yes"]
RUN ["apt", "install", "--yes", "make", "git", "curl", "protobuf-compiler", "jq", "cmake"]
RUN ["git", "clone", "-b", "feature/cost-accounted-f1r3node-asi-main-scala", "https://github.com/asi-alliance/asi-chain-client.git", "."]
RUN ["git", "checkout", "--detach", "3aaaa7e3be8d3a04399cfb7ee4e2425d165df0de"]
RUN ["cargo", "build", "--locked"]

COPY ./bot.sh ./deployer.sh

ENTRYPOINT ["bash", "deployer.sh"]