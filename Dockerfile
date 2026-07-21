FROM cm2network/steamcmd

ENV STEAM_APPID="1" \
    STEAM_USER="anonymous" \
    STEAM_INSTALL_DIR="/var/steamapps/"



CMD [ "/home/steam/steamcmd/steamcmd.sh", "+force_install_dir", "${STEAM_INSTALL_DIR}", "+login", "${STEAM_USER}", "+app_update", "${STEAM_APPID}", "validate", "+quit" ]
