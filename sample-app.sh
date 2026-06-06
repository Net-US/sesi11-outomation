#!/bin/bash

# Buat direktori temporary
mkdir tempdir
mkdir tempdir/templates
mkdir tempdir/static

# Copy semua file yang dibutuhkan
cp sample_app.py tempdir/.
cp -r templates/* tempdir/templates/.
cp -r static/* tempdir/static/.

# Buat Dockerfile
echo "FROM python:3.11" > tempdir/Dockerfile
echo "RUN pip install --no-cache-dir --progress=off flask" >> tempdir/Dockerfile
echo "COPY ./static /home/myapp/static/" >> tempdir/Dockerfile
echo "COPY ./templates /home/myapp/templates/" >> tempdir/Dockerfile
echo "COPY sample_app.py /home/myapp/" >> tempdir/Dockerfile
echo "EXPOSE 8080" >> tempdir/Dockerfile
echo "CMD python3 /home/myapp/sample_app.py" >> tempdir/Dockerfile

# Build Docker container
cd tempdir
docker build -t sampleapp .

# Jalankan container
docker run -t -d -p 8080:8080 --name samplerunning sampleapp

# Tampilkan container yang berjalan
docker ps -a
