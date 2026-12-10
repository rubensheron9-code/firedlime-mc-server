# FiredLime Minecraft server

Eaglercraft 1.12 survival server for the FiredLime games site, hosted free on Render.

- Paper 1.12.2 backend, EaglerXServer plugin provides the Eaglercraft WebSocket listener on the same port
- LoginSecurity for in-game /register and /login
- Tuned for the Render free 512 MB plan (256M heap, single GC thread)

Deployed from the Render Blueprint (render.yaml). The free plan sleeps after 15 minutes without traffic and wakes on the next join; a keep-alive ping keeps it up so the world survives.
