# social-auto-upload - upstream mainline install (per docs/install.md):
#   uv pip install -e .   (deps from pyproject.toml, registers the `sau` command)
#   patchright install chromium
#   cp conf.example.py conf.py
# No node/frontend stage (web UI is legacy), no requirements.txt (legacy compat file).

FROM python:3.10.19

WORKDIR /app

ENV PLAYWRIGHT_BROWSERS_PATH=/opt/playwright
ENV PYTHONUNBUFFERED=1

# System libraries for full patchright chromium (+ libGL/libglib for opencv)
RUN apt-get update && apt-get install -y --no-install-recommends \
    libnss3 \
    libnspr4 \
    libdbus-1-3 \
    libatk1.0-0 \
    libatk-bridge2.0-0 \
    libatspi2.0-0 \
    libcairo2 \
    libcups2 \
    libdrm2 \
    libpango-1.0-0 \
    libx11-6 \
    libxcb1 \
    libxcomposite1 \
    libxdamage1 \
    libxext6 \
    libxfixes3 \
    libxrandr2 \
    libgbm1 \
    libxkbcommon0 \
    libasound2 \
    libgl1 \
    libglib2.0-0 \
    xvfb \
    && rm -rf /var/lib/apt/lists/*

RUN pip config set global.index-url https://mirrors.tuna.tsinghua.edu.cn/pypi/web/simple
RUN pip install --no-cache-dir uv

COPY . .

RUN cp conf.example.py conf.py

RUN uv pip install --system -e .

RUN patchright install chromium

# CLI standby: compose/exec drives `sau ...` commands against this container.
CMD ["sleep", "infinity"]
