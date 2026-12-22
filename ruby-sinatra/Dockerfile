FROM ruby:3.3-slim
WORKDIR /app
COPY Gemfile .
RUN bundle install
COPY app.rb .
ENV PORT=8080
EXPOSE 8080
CMD ["bundle", "exec", "ruby", "app.rb"]
