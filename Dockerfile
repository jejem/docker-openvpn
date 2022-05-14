FROM debian:bullseye-slim
MAINTAINER Jérémy "Jejem" Desvages <jejem@phyrexia.org>

ENV DEBIAN_FRONTEND noninteractive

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

ENTRYPOINT ["/usr/sbin/openvpn"]

CMD ["--help"]
