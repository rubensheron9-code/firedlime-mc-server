FROM itzg/minecraft-server:java17

COPY --chmod=755 scripts/render-start.sh /render-start.sh

# FiredLime server config, baked as defaults so no dashboard env vars are needed.
# Values with spaces are quoted (Dockerfile ENV strips the quotes); PLUGINS is a
# comma-separated list, space separation is not supported by the itzg image.
ENV COPY_CONFIG_DEST=/data \
    EULA=TRUE \
    TYPE=PAPER \
    VERSION=1.12.2 \
    PAPER_BUILD=1620 \
    PAPER_CHANNEL=default \
    MEMORY=256M \
    INIT_MEMORY=128M \
    MAX_MEMORY=256M \
    JVM_OPTS="-XX:+UseSerialGC -XX:ActiveProcessorCount=1 -Xss1024k -XX:MaxMetaspaceSize=96M -XX:MaxDirectMemorySize=48M -XX:ReservedCodeCacheSize=12M" \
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
    MOTD="FiredLime Minecraft Server" \
    PLUGINS="https://github.com/lax1dude/eaglerxserver/releases/download/v1.1.1/EaglerXServer.jar,https://github.com/lenis0012/LoginSecurity/releases/download/v3.3.1/LoginSecurity-Spigot-3.3.1.jar,https://cdn.modrinth.com/data/Vebnzrzj/versions/kDV5uNjT/LuckPerms-Bukkit-5.5.95.jar,https://github.com/EssentialsX/Essentials/releases/download/2.19.7/EssentialsX-2.19.7.jar,https://github.com/EssentialsX/Essentials/releases/download/2.19.7/EssentialsXSpawn-2.19.7.jar,https://github.com/EssentialsX/Essentials/releases/download/2.19.7/EssentialsXChat-2.19.7.jar,https://github.com/MilkBowl/Vault/releases/download/1.7.3/Vault.jar,https://cdn.modrinth.com/data/1u6JkXh5/versions/JezAXbj7/worldedit-bukkit-6.1.9.jar"

ENTRYPOINT ["/render-start.sh"]
