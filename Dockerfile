FROM debian:bullseye-slim
MAINTAINER Jérémy "Jejem" Desvages <jejem@phyrexia.org>

RUN set -eux; \
    apt-get update; \
    apt-get install -y --no-install-recommends \
        easy-rsa \
        openvpn \
    ; \
    rm -rf /var/lib/apt/lists/*

RUN mkdir -p /run/openvpn

EXPOSE 1194/udp

VOLUME ["/etc/openvpn", "/usr/share/easy-rsa/pki"]

CMD ["/usr/sbin/openvpn", "--status", "/run/openvpn/server.status", "10", "--cd", "/etc/openvpn", "--config", "/etc/openvpn/server.conf", "--writepid", "/run/openvpn/server.pid"]
