FROM ubuntu:20.04

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && \
    apt-get install -y git golang-go make gcc g++ pkg-config libonig-dev curl jq dos2unix tzdata && \
    rm -rf /var/lib/apt/lists/*

WORKDIR /tmp
RUN git clone https://github.com/logstash-plugins/logstash-patterns-core.git && \
    git clone https://github.com/fstab/grok_exporter.git

WORKDIR /tmp/grok_exporter
RUN go build -o grok-exporter .

RUN mv grok-exporter /usr/local/bin/

RUN mkdir -p /etc/grok_patterns

RUN cp -r /tmp/logstash-patterns-core/patterns/* /etc/grok_patterns/

RUN find /etc/grok_patterns -type f -exec dos2unix {} \;

COPY grok-exporter.yml /etc/grok-exporter.yml
COPY grok_postgres.yml /etc/grok_postgres.yml

COPY grok_patterns/ /etc/grok_patterns/
RUN find /etc/grok_patterns -name ".DS_Store" -delete
RUN dos2unix /etc/grok_patterns/*.patterns || true

EXPOSE 9144 9145

HEALTHCHECK --interval=30s --timeout=5s --start-period=10s --retries=3 \
  CMD curl -f http://localhost:9144/metrics && curl -f http://localhost:9145/metrics || exit 1

WORKDIR /

CMD ["sh", "-c", "grok-exporter -config /etc/grok-exporter.yml & grok-exporter -config /etc/grok_postgres.yml"]