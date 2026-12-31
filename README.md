# Tweety

[![Test](https://github.com/HillsideLab/tweety/actions/workflows/test.yml/badge.svg)](https://github.com/HillsideLab/tweety/actions/workflows/test.yml)

A small photo posting app built with Ruby on Rails.
Live at <https://tweety.hillsidelab.net/>.

![The top page of the live site](docs/screenshot.jpg)

Photos in the screenshot are from [Unsplash](https://unsplash.com/).

I built it in January 2023 while learning Rails. In December 2026 I hardened it,
then moved it from Ruby 2.5 and Rails 5.2 to Ruby 4.1 and Rails 8.1. The old
version is kept in the [v1-rails5](https://github.com/HillsideLab/tweety/tree/v1-rails5) tag.

## Features

- Sign up, log in and log out
- Post a short text with an image URL
- Edit and delete your own posts
- Comment on posts
- Per-user post lists with pagination

## Stack

| Area | Tools |
|---|---|
| Application | Ruby 4.1, Rails 8.1, Devise 5, Kaminari, Puma, Propshaft |
| Database | MySQL 9.7 |
| Infrastructure | Docker Compose, nginx, Let's Encrypt, Ubuntu VPS |
| CI | GitHub Actions, Minitest, Brakeman, bundler-audit |

## Upgrade from Rails 5.2

| Before | After |
|---|---|
| Ruby 2.5.1, Rails 5.2, MySQL 5.6, all past end of life | Ruby 4.1, Rails 8.1, MySQL 9.7 |
| Sass with Compass, which is no longer maintained | Plain CSS with the same look |
| Asset pipeline with rails-ujs, Turbolinks and CoffeeScript | Propshaft and no JavaScript; delete and log out are forms |
| A source directory mounted into the container | A self-contained image that runs as a non-root user |

Existing accounts keep their passwords.

## Hardening in 2026

| Problem | Fix |
|---|---|
| An image URL was written into a `style` attribute as is, so a post could add its own CSS to the page | Accept only http(s) URLs and quote them in the CSS string |
| Deleting an account left its posts behind, which broke the pages that listed them | Delete posts and comments with the account |
| Posts, comments and nicknames were not validated | Add presence, length and format checks |
| Anyone logged in could open the edit page of another user's post | Check ownership before edit, update and delete |
| Sign up and log in had no rate limit | Limit them in nginx |
| Cookies were not marked secure | Turn on `force_ssl` |
| Unused framework features exposed extra routes | Stop loading Active Storage and Action Cable |
| The app connected to the database as root with a default password | Use a user limited to one database, with random passwords |
| Outdated gems, and an image that no longer built | Update gems within Ruby 2.5 and fix the Dockerfile |

## Test

    docker compose -p tweety-test -f docker-compose.test.yml run --build --rm web
    docker compose -p tweety-test -f docker-compose.test.yml run --rm --no-deps audit

The first command runs the tests and Brakeman, the second checks the gems for
known vulnerabilities. GitHub Actions runs both on every push.

## Production

    docker build -t tweety_web:rails8 .
    docker compose -p tweety -f docker-compose.prod.yml up -d

The container creates or migrates its database when it starts. Secrets are not
committed:

- `.env.prod`: `SECRET_KEY_BASE` and `DATABASE_URL` (a database user limited to
  the app's database)
- `/etc/tweety/db.env`: `MYSQL_ROOT_PASSWORD`

The database user is created once by hand. nginx settings to add are in
`deploy/`.

## Font

`app/assets/fonts/font_1_honokamin.ttf` is Honoka Mincho, (c) Information-technology
Promotion Agency, Japan (IPA), HONOKA Project. It is distributed under the
[IPA Font License Agreement v1.0](app/assets/fonts/IPA_Font_License_Agreement_v1.0.txt).
