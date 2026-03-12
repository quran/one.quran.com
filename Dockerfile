FROM phusion/passenger-customizable:0.9.17

# set correct environment variables
ENV HOME /root

# use baseimage-docker's init process
CMD ["/sbin/my_init"]

# customizing passenger-customizable image
RUN /pd_build/ruby2.2.sh
RUN /pd_build/redis.sh

# native passenger
RUN ruby2.2 -S passenger-config build-native-support
RUN setuser app ruby2.2 -S passenger-config build-native-support

# nginx
RUN rm /etc/service/nginx/down
RUN rm /etc/nginx/sites-enabled/default
ADD docker/one.quran.com /etc/nginx/sites-enabled/one.quran.com
ADD docker/env.conf /etc/nginx/main.d/env.conf
ADD docker/gzip.conf /etc/nginx/conf.d/gzip.conf

# logrotate
COPY docker/nginx.logrotate.conf /etc/logrotate.d/nginx
RUN cp /etc/cron.daily/logrotate /etc/cron.hourly

# setup gems
WORKDIR /tmp
ADD Gemfile Gemfile
ADD Gemfile.lock Gemfile.lock
RUN bundle install

# setup the app
RUN mkdir /home/app/quran
# NOTE: .dockerignore now excludes .env*, config/secrets.yml, .git, spec/, etc.
ADD . /home/app/quran/

WORKDIR /home/app/quran

# SECURITY: Set ownership and drop privileges where possible.
# The app directory should be owned by the 'app' user, not root.
RUN chown -R app:app /home/app/quran
RUN mkdir -p /var/log/nginx/one.quran.com

# cleanup apt
RUN apt-get clean && rm -rf /var/lib/apt/lists/* /tmp/* /var/tmp/*

# expose port 3000
EXPOSE 3000
