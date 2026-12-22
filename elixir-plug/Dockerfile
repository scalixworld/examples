FROM elixir:1.17-alpine
WORKDIR /app
RUN mix local.hex --force && mix local.rebar --force
COPY mix.exs .
RUN mix deps.get && mix deps.compile
COPY lib ./lib
ENV PORT=8080
EXPOSE 8080
CMD ["mix", "run", "--no-halt"]
