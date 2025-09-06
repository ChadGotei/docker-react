FROM node:alpine as builder 
WORKDIR '/app'
COPY package.json .
RUN npm install
COPY . .

RUN npm run build

# '/app/build' -> this is where our stufff is that we want nginx server to have access to
FROM nginx
COPY --from=builder /app/build /usr/share/nginx/html
