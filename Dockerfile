FROM alpine:3.20
RUN apk add --no-cache curl unzip ca-certificates
WORKDIR /app
RUN curl -L -o xray.zip https://github.com/XTLS/Xray-core/releases/latest/download/Xray-linux-64.zip && unzip xray.zip && chmod +x xray && rm xray.zip
COPY config.json start.sh ./
RUN chmod +x start.sh
CMD ["sh", "start.sh"]
