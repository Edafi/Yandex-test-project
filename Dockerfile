FROM nginx:alpine

RUN mkdir -p /var/www/public/
COPY ./html/ /var/www/public/
RUN chown -R nginx:nginx /var/www/public && chmod -R 755 /var/www/public
COPY ./nginx.conf /etc/nginx/conf.d/default.conf

EXPOSE 80
