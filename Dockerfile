FROM python:3.8
WORKDIR /app
COPY . .
RUN pip install flask==1.0.2 Werkzeug==0.15.6 Jinja2==2.10.3 itsdangerous==1.1.0 MarkupSafe==1.1.1 marshmallow==2.16.3 pymongo==3.12.3 flask-cors==3.0.7
ENV FLASK_APP=app/http/api/endpoints.py
ENV FLASK_ENV=development
EXPOSE 4433
CMD ["python", "-m", "flask", "run", "--host=0.0.0.0", "--port=4433"]
