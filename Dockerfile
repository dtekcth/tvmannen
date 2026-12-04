FROM ghcr.io/astral-sh/uv:python3.11-trixie@sha256:4f033ad02a8cab8e05dad492576d375dcd077689c7fbfee7c67e836af05b0edf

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
