FROM nginx:alpine

RUN rm /etc/nginx/conf.d/default.conf
COPY nginx.conf /etc/nginx/conf.d/

COPY index.html privacy-policy.html terms.html delete-account.html styles.css logo.png findy-release.apk version.json /usr/share/nginx/html/
COPY assets /usr/share/nginx/html/assets/

EXPOSE 8080

CMD ["nginx", "-g", "daemon off;"]
