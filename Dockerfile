FROM python:3.11-slim

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    PIP_NO_CACHE_DIR=1 \
    JUPYTER_ENABLE_LAB=yes

WORKDIR /workspace

RUN apt-get update && apt-get install -y --no-install-recommends \
    build-essential \
    curl \
    && rm -rf /var/lib/apt/lists/*

COPY requirements.txt /tmp/requirements.txt
RUN pip install --upgrade pip && pip install -r /tmp/requirements.txt

# Register Jupyter kernel explicitly
RUN python -m ipykernel install --sys-prefix --name d2c-skincare --display-name "Python 3 (D2C Skincare Analytics)"

# Install ffmpeg and typography fonts for chart/carousel/video rendering
RUN apt-get update && apt-get install -y --no-install-recommends \
    ffmpeg \
    fonts-lato \
    fonts-liberation \
    && rm -rf /var/lib/apt/lists/*

EXPOSE 8888

CMD ["jupyter", "lab", "--ip=0.0.0.0", "--port=8888", "--no-browser", "--allow-root", "--IdentityProvider.token=", "--ServerApp.password="]

