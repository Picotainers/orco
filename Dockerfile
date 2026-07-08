FROM python:3.11-slim-bookworm AS builder

ARG ORCO_VERSION=0.1.2

RUN apt-get update \
    && apt-get install -y --no-install-recommends ca-certificates build-essential \
    && rm -rf /var/lib/apt/lists/*

RUN python -m venv /opt/venv
ENV PATH=/opt/venv/bin:$PATH \
    PIP_NO_CACHE_DIR=1

RUN pip install --upgrade pip setuptools wheel \
    && pip install "orcomics==${ORCO_VERSION}"

FROM python:3.11-slim-bookworm

RUN apt-get update \
    && apt-get install -y --no-install-recommends ca-certificates \
    && rm -rf /var/lib/apt/lists/*

COPY --from=builder /opt/venv /opt/venv

ENV PATH=/opt/venv/bin:$PATH
WORKDIR /work

ENTRYPOINT ["python"]
CMD ["-c", "import orcomics; print('orcomics installed')"]
