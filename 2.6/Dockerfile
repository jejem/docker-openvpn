FROM debian:trixie-slim
LABEL maintainer="Jérémy \"Jejem\" Desvages <jejem@phyrexia.org>"

RUN set -eux; \
    apt-get update; \
    apt-get install -y --no-install-recommends \
        easy-rsa \
        iptables \
        openvpn \
    ; \
    rm -rf /var/lib/apt/lists/*

RUN mkdir -p /run/openvpn

EXPOSE 1194/udp

VOLUME ["/etc/openvpn"]

ENTRYPOINT ["/usr/sbin/openvpn"]
