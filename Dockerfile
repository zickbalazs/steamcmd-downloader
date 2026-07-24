FROM cm2network/steamcmd

LABEL \
    org.opencontainers.image.base.name="docker.io/cm2network/steamcmd" \
    org.opencontainers.image.title="SteamCMD Downloader" \
    org.opencontainers.image.description="A container responsible for downloading through the SteamCMD Tool, can be used i.e.: downloading dedicated servers" \
    org.opencontainers.image.source="https://github.com/zickbalazs/steamcmd-downloader"
    org.opencontainers.image.licenses="MIT"

ENV STEAM_APPID="1" \
    STEAM_USER="anonymous" \
    STEAM_PASSWORD="" \
    STEAM_INSTALL_DIR="/var/steamapps/"


CMD [ "/home/steam/steamcmd/steamcmd.sh", "+force_install_dir", "${STEAM_INSTALL_DIR}", "+login", "${STEAM_USER}", "${STEAM_PASSWORD}", "+app_update", "${STEAM_APPID}", "validate", "+quit" ]
