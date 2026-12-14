FROM node:26

ENV PLAYWRIGHT_BROWSERS_PATH=/usr/local/playwright-browsers

RUN npm install -g @harvard-lil/scoop
ADD constants.js.patch .
RUN patch /usr/local/lib/node_modules/@harvard-lil/scoop/constants.js constants.js.patch
RUN apt-get update && \
    apt-get install -y libnss3 libatk-bridge2.0-0 libcups2 && \
    rm -rf /var/lib/apt/lists/*
RUN npx playwright install-deps chromium

ENTRYPOINT ["scoop"]