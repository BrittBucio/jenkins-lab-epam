FROM node:14-slim
WORKDIR /app
COPY app.js .
CMD ["node", "app.js"]
