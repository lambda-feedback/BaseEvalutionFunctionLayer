ARG PYTHON_VERSION

# Base image is Python 3.9/3.10/3.11/3.12 provided by AWS Lambda in Docker Hub
FROM public.ecr.aws/lambda/python:${PYTHON_VERSION}

WORKDIR /app

# Install backend dependencies
COPY requirements.txt base_requirements.txt
RUN pip3 install -r base_requirements.txt

# Copy the scripts
COPY __init__.py ./app/
COPY handler.py ./app/
COPY tests/*.py ./app/tests/
COPY tools/*.py ./app/tools/
COPY schemas/ ./app/schemas/

ENV SCHEMA_DIR=/app/app/schemas/
