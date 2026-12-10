FROM node:26

RUN npm install -g @harvard-lil/scoop
RUN apt-get update && \
    apt-get install -y libnss3 libatk-bridge2.0-0 libcups2 && \
    rm -rf /var/lib/apt/lists/*
RUN npx playwright install-deps chromium

ENTRYPOINT ["scoop"]