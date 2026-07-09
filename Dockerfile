# Distroless Ruby runtime (rare). Builder on Debian slim (glibc), runtime on
# gcr.io/distroless/base-debian12 (glibc). Verifies libc trusted-source matching.
FROM ruby:3.3-slim-bookworm AS builder

WORKDIR /app
COPY Gemfile Gemfile.lock ./
RUN bundle install
COPY . .

# Distroless base: glibc, no shell, no package manager.
FROM gcr.io/distroless/base-debian12

WORKDIR /app

# Ruby interpreter + installed gems live under /usr/local; bring the glibc
# shared libraries Ruby links against (libyaml, libssl, libz, libgmp, ...).
COPY --from=builder /usr/local /usr/local
COPY --from=builder /usr/lib/x86_64-linux-gnu /usr/lib/x86_64-linux-gnu
COPY --from=builder /app /app

ENV GEM_HOME=/usr/local/bundle \
    GEM_PATH=/usr/local/bundle \
    PATH=/usr/local/bundle/bin:/usr/local/bin:/usr/bin:/bin

EXPOSE 3000
CMD ["/usr/local/bin/ruby", "server.rb"]
