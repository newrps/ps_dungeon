FROM node:lts-alpine
WORKDIR /app
COPY server.js ./server.js
ENV PORT=8787
ENV DATA_DIR=/data
VOLUME ["/data"]
EXPOSE 8787
CMD ["node", "server.js"]
