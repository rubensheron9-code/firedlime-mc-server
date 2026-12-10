FROM itzg/minecraft-server:java17

COPY --chmod=755 scripts/render-start.sh /render-start.sh

# FiredLime server config, baked as defaults so no dashboard env vars are needed
# NOTE: no quotes around values. Dockerfile ENV keeps literal quotes in the value,
# which breaks the plugin downloader (java.net.URISyntaxException on the leading ").
ENV COPY_CONFIG_DEST=/data \
    EULA=TRUE \
    TYPE=PAPER \
    VERSION=1.12.2 \
    PAPER_BUILD=1620 \
    PAPER_CHANNEL=default \
    MEMORY=256M \
    INIT_MEMORY=128M \
    MAX_MEMORY=256M \
    JVM_OPTS=-XX:+UseSerialGC -XX:ActiveProcessorCount=1 -Xss192k -XX:MaxMetaspaceSize=96M -XX:MaxDirectMemorySize=48M -XX:ReservedCodeCacheSize=12M \
    MALLOC_ARENA_MAX=1 \
    CLEAN_SERVER_LIBRARIES=false \
    ONLINE_MODE=false \
    ENABLE_RCON=false \
    ENABLE_AUTOPAUSE=false \
    ENABLE_AUTOSTOP=false \
    USE_AIKAR_FLAGS=false \
    MODE=survival \
    DIFFICULTY=normal \
    PVP=true \
    MAX_PLAYERS=8 \
    VIEW_DISTANCE=4 \
    SPAWN_PROTECTION=0 \
    ALLOW_FLIGHT=true \
    ENABLE_COMMAND_BLOCK=true \
    MOTD=FiredLime Minecraft Server \
    PLUGINS=https://github.com/lax1dude/eaglerxserver/releases/download/v1.1.1/EaglerXServer.jar https://github.com/lenis0012/LoginSecurity/releases/download/v3.3.1/LoginSecurity-Spigot-3.3.1.jar

ENTRYPOINT ["/render-start.sh"]
