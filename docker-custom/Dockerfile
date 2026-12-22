FROM python:3.12-slim
WORKDIR /app
RUN useradd -u 1000 -m appuser
COPY server.py .
USER 1000
ENV PORT=8080
EXPOSE 8080
CMD ["python", "server.py"]
