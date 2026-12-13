FROM mcr.microsoft.com/devcontainers/base:ubuntu

ENV DEBIAN_FRONTEND=noninteractive
ENV DISPLAY=:1
ENV VNC_GEOMETRY=1280x800

RUN apt-get update \
    && apt-get install -y --no-install-recommends \
       xfce4 xfce4-goodies \
       xvfb x11vnc novnc websockify supervisor \
       dbus-x11 xterm firefox \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

RUN mkdir -p /opt/novnc \
    && ln -s /usr/share/novnc/vnc.html /opt/novnc/index.html

COPY supervisord.conf /etc/supervisor/conf.d/xfce.conf

EXPOSE 6080

CMD ["/usr/bin/supervisord", "-n", "-c", "/etc/supervisor/supervisord.conf"]
