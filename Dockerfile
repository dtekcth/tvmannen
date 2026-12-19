FROM ghcr.io/astral-sh/uv:python3.11-trixie@sha256:ee72f084b3aeebeb059179a1a5692634f9ab505f57c112f5281a76d1b78ef17a

RUN mkdir /src
WORKDIR /src

COPY uv.lock /src
COPY pyproject.toml /src
RUN uv sync
COPY src /src/

ENV SECRET_KEY verysecretXd
ENV PORT 4001
EXPOSE $PORT

CMD uv run uwsgi --enable-threads --http-socket :$PORT --module tv:app
