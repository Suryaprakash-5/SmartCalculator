FROM nginx:alpine

COPY calculator.html /usr/share/nginx/html/index.html
COPY calculator.css /usr/share/nginx/html/calculator.css
COPY calculator.js /usr/share/nginx/html/calculator.js

EXPOSE 80
