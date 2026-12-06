FROM debian:bookworm-slim
RUN apt-get update && apt-get install -y curl ca-certificates && rm -rf /var/lib/apt/lists/*
RUN curl -fsSL https://github.com/SagerNet/sing-box/releases/download/v1.13.13/sing-box-1.13.13-linux-amd64.tar.gz -o /tmp/sb.tgz && tar xzf /tmp/sb.tgz -C /usr/local/bin --strip-components=1 && rm -f /tmp/sb.tgz
COPY run.sh /run.sh
RUN chmod +x /run.sh
CMD ["/run.sh"]
