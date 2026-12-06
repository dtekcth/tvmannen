FROM ghcr.io/astral-sh/uv:python3.11-trixie@sha256:a655c27a7f9ca39371974b64677948c94fd897cfcc6716dd43398449017a077c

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
