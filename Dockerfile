FROM node:17-alpine3.12

WORKDIR /usr/app

COPY ./api-nlwValoriza/*.json ./
COPY ./api-nlwValoriza/*.lock ./
RUN yarn install

COPY . .
EXPOSE 3001

CMD [ "yarn", "dev" ]
