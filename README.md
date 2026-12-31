# Tweety

A small posting app on Ruby 2.5.1, Rails 5.2 and MySQL 5.6.

## Test

    docker compose -p tweety-test -f docker-compose.test.yml run --build --rm web

GitHub Actions runs the same command on every push.

## Production

    docker compose -p tweety -f docker-compose.prod.yml up -d

Secrets are read from `.env.prod`, which is not committed.
nginx settings to add are in `deploy/`.
