FROM python:3.13-alpine
RUN apk upgrade --no-cache && pip uninstall -y pip
RUN adduser -D appuser
COPY app/app.py /app/app.py
USER appuser
EXPOSE 8000
HEALTHCHECK CMD wget -qO- http://127.0.0.1:8000 || exit 1
CMD ["python", "/app/app.py"]
