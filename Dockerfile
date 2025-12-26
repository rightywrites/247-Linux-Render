# -------------------------------------------------------
# 🚀 24/7 OPTIMIZED LINUX DESKTOP FOR RENDER
# Base Image: Ubuntu + XFCE (Lightweight) + NoVNC
# -------------------------------------------------------

FROM accetto/ubuntu-vnc-xfce-g3

# Root user ban kar zaroori apps install karenge
USER 0

# System update aur tools installation
# Hum Chromium browser daal rahe hain kyunki ye halka hai
RUN apt-get update && \
    apt-get install -y \
    chromium-browser \
    wget \
    git \
    python3 \
    python3-pip \
    nano \
    htop \
    && apt-get clean && \
    rm -rf /var/lib/apt/lists/*

# Screen Resolution set karte hain (HD quality ke liye)
ENV VNC_RESOLUTION=1280x720

# User wapis normal set karte hain (Security ke liye zaroori hai)
USER 1001

# Port expose karte hain (Render ko batane ke liye)
EXPOSE 6901

# Container start hone par ye command chalegi
ENTRYPOINT ["/docker-startup/vnc_startup.sh"]
CMD ["--wait"]
