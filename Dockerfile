FROM node

WORKDIR /app

COPY package-lock.json package.json server.js public/index.html /app/

EXPOSE 3000

RUN npm install 

CMD ["npm" "start" public/index.html]