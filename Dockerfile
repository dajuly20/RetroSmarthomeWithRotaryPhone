FROM debian:bullseye-slim

RUN apt-get update && apt-get install -y \
    asterisk \
    wget \
    && rm -rf /var/lib/apt/lists/*

# Custom sounds
COPY asteriskCustomSounds/ /var/lib/asterisk/sounds/custom/

# Asterisk config
COPY asterisk/sip.conf      /etc/asterisk/sip.conf
COPY asterisk/extensions.conf /etc/asterisk/extensions.conf

# smarthome script
COPY smarthome.sh /usr/bin/smarthome.sh
RUN chmod +x /usr/bin/smarthome.sh

COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

EXPOSE 5060/udp
EXPOSE 5060/tcp
# RTP media ports
EXPOSE 10000-10100/udp

ENTRYPOINT ["/entrypoint.sh"]
