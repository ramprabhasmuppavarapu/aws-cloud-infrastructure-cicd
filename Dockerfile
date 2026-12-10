FROM python:3.12-slim
WORKDIR /app
COPY app.py .
USER 10001
EXPOSE 8080
HEALTHCHECK --interval=30s CMD python -c "import urllib.request; urllib.request.urlopen('http://localhost:8080/health')"
CMD ["python","app.py"]
