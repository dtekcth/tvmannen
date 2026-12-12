FROM ghcr.io/astral-sh/uv:python3.11-trixie@sha256:25c07615395595449d0a3916cbfda45959bc8930587f50b80418dd5c02c2c7ec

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
