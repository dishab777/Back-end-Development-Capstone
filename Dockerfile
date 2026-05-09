FROM python:3.9.16-slim

ENV PYTHONBUFFERED 1
ENV PYTHONWRITEBYTECODE 1

RUN apt-get update \
    && apt-get install -y netcat

ENV APP=/app

# 2. Change the workdir.
WORKDIR $APP

# 3. Install the requirements
COPY requirements.txt $APP

# 4. Install requirements from requirements.txt
RUN pip3 install -r requirements.txt

# 5. Copy the rest of the files
COPY . $APP

# 6. Expose port 8000
EXPOSE 8000

RUN chmod +x /app/entrypoint.sh

ENTRYPOINT ["/bin/bash","/app/entrypoint.sh"]

# 7. Run the application
CMD ["python", "manage.py", "runserver", "0.0.0.0:8000"]