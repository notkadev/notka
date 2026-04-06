# ── Stage 1: dependencies ────────────────────────────────────────
FROM elixir:1.17-alpine AS deps

RUN apk add --no-cache build-base git curl

WORKDIR /app

RUN mix local.hex --force && mix local.rebar --force

COPY mix.exs mix.lock ./
RUN mix deps.get --only prod

# ── Stage 2: build release ───────────────────────────────────────
FROM deps AS build

COPY config ./config
COPY lib    ./lib
COPY priv   ./priv

ENV MIX_ENV=prod

RUN mix deps.compile
RUN mix compile
RUN mix release

# ── Stage 3: runtime (minimal) ───────────────────────────────────
FROM alpine:3.19 AS runtime

RUN apk add --no-cache libstdc++ openssl ncurses-libs curl bash

WORKDIR /app

COPY --from=build /app/_build/prod/rel/notka ./

EXPOSE 4000

CMD ["/app/bin/notka", "start"]