# Pi in einem Container. Von deinen Dateien sieht Pi nur den Projektordner, aus dem du startest.
# Netzwerk und Dienste auf deinem Mac (zum Beispiel Ollama) erreicht Pi weiterhin.
# Grundlage: offizielle Pi-Doku (docs/containerization.md), ergänzt um Python und Ollama.
FROM node:24.24.0-bookworm-slim

RUN apt-get update \
  && apt-get install -y --no-install-recommends bash ca-certificates git ripgrep fd-find python3 \
  && rm -rf /var/lib/apt/lists/*
RUN npm install -g --ignore-scripts @earendil-works/pi-coding-agent@1.11.0

COPY --chown=node:node models.json settings.json /home/node/.pi/agent/
RUN chown -R node:node /home/node/.pi

WORKDIR /workspace
USER node
ENTRYPOINT ["pi"]
