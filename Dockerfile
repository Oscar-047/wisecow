FROM ubuntu:22.04

RUN apt-get update && apt-get install -y --no-install-recommends fortune-mod fortunes-min cowsay netcat-openbsd && rm -rf /var/lib/apt/lists/*

WORKDIR /app

COPY wisecow.sh .

RUN sed -i 's/\r$//' /app/wisecow.sh && chmod +x /app/wisecow.sh

ENV PATH="/usr/games:${PATH}"

EXPOSE 4499

CMD ["./wisecow.sh"]