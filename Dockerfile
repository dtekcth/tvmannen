FROM ghcr.io/astral-sh/uv:python3.11-trixie@sha256:82f4be667a85417ff3b85fe9e85a3b26499958a10061d73d1f01caca56be1a9f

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
