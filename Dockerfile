FROM python:3.6-alpine
WORKDIR /application
RUN pip install flask
COPY . .
EXPOSE 8080
ENTRYPOINT [ "python", "app.py" ]