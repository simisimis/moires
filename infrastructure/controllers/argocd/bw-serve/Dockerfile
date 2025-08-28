FROM ubuntu:24.04
ENV DEBIAN_FRONTEND=noninteractive
ARG BW_VERSION=2025.7.0
WORKDIR /usr/local/bin
RUN apt update && apt install -y --no-install-recommends curl ca-certificates unzip libsecret-1-0 jq;\
    apt clean autoclean; \
		apt autoremove --yes; \
		rm -rf /var/lib/{apt,cache,log}/

COPY entrypoint.sh .
RUN chmod +x ./entrypoint.sh
RUN curl -LO "https://github.com/bitwarden/clients/releases/download/cli-v${BW_VERSION}/bw-linux-${BW_VERSION}.zip" \
  && unzip *.zip && chmod +x ./bw
ENTRYPOINT [ "/usr/local/bin/entrypoint.sh" ]
