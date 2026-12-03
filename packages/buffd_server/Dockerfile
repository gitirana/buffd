FROM dart:3.14.0 AS build

WORKDIR /app
COPY pubspec.lock .
COPY packages/buffd_server buffd_server
RUN printf '%s\n' \
  'name: _' \
  'environment:' \
  '  sdk: ^3.14.0' \
  'workspace:' \
  '  - buffd_server' \
  > pubspec.yaml
RUN dart pub get

WORKDIR /app/buffd_server
RUN dart build cli --target bin/main.dart --output build
RUN mv build/bundle/bin/main build/bundle/bin/server
RUN mkdir -p config web migrations

FROM alpine:latest
WORKDIR /app

ENV runmode=staging
ENV serverid=default
ENV logging=normal
ENV role=monolith

COPY --from=build /runtime/ /
COPY --from=build /app/buffd_server/build/bundle/ ./
COPY --from=build /app/buffd_server/config/ config/
COPY --from=build /app/buffd_server/web/ web/
COPY --from=build /app/buffd_server/migrations/ migrations/
COPY --from=build /app/buffd_server/lib/src/generated/protocol.yaml lib/src/generated/protocol.yaml

RUN adduser -D -H buffd
USER buffd

EXPOSE 8080

ENTRYPOINT ["/bin/sh", "-c", "SERVERPOD_API_SERVER_PORT=${PORT:-8080} exec ./bin/server --mode=$runmode --server-id=$serverid --logging=$logging --role=$role --apply-migrations"]
