FROM oven/bun:1-alpine
WORKDIR /app
COPY index.ts .
ENV PORT=8080
EXPOSE 8080
USER bun
CMD ["bun", "run", "index.ts"]
