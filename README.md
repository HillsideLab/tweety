# Tweety

A small posting app on Ruby 2.5.1, Rails 5.2 and MySQL 5.6.

## Test

    docker compose -p tweety-test -f docker-compose.test.yml run --build --rm web

GitHub Actions runs the same command on every push.

## Production

    docker compose -p tweety -f docker-compose.prod.yml up -d

Secrets are not committed:

- `.env.prod`: `RAILS_ENV`, `SECRET_KEY_BASE`, `DATABASE_URL` (a database user
  limited to the app's database) and the `RAILS_*` flags
- `/etc/tweety/db.env`: `MYSQL_ROOT_PASSWORD`
nginx settings to add are in `deploy/`.

## Font

`app/assets/fonts/font_1_honokamin.ttf` is Honoka Mincho, (c) Information-technology
Promotion Agency, Japan (IPA), HONOKA Project. It is distributed under the
[IPA Font License Agreement v1.0](app/assets/fonts/IPA_Font_License_Agreement_v1.0.txt).
