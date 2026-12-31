# Node comes from the official image because the Debian release behind
# ruby:2.5.1 no longer has working apt repositories.
FROM ruby:2.5.1
COPY --from=node:16-stretch-slim /usr/local/bin/node /usr/local/bin/node
WORKDIR /app
COPY Gemfile Gemfile.lock /app/
RUN bundle install
COPY . /app
