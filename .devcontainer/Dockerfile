FROM mcr.microsoft.com/devcontainers/base:ubuntu

ENV DEBIAN_FRONTEND=noninteractive
ENV DISPLAY=:1

RUN apt-get update \
    && apt-get install -y --no-install-recommends \
       xfce4 xfce4-goodies \
       dbus dbus-x11 \
       xvfb x11vnc \
       novnc websockify \
       supervisor xterm firefox \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/* \
    && mkdir -p /tmp/runtime-vscode \
    && chown vscode:vscode /tmp/runtime-vscode \
    && chmod 700 /tmp/runtime-vscode

COPY start-xfce.sh /usr/local/bin/start-xfce.sh
RUN chmod +x /usr/local/bin/start-xfce.sh

EXPOSE 6080

CMD ["/usr/local/bin/start-xfce.sh"]
