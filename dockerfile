# Stage 1 – Build Stage
FROM node:18-alpine AS builder

WORKDIR /app
COPY package*.json ./
RUN npm install --only=production
COPY . .

# Stage 2 – Final Clean Image
FROM node:18-alpine

WORKDIR /app

# Non-root user create
RUN addgroup -S appgroup && adduser -S appuser -G appgroup

COPY --from=builder /app /app

USER appuser

EXPOSE 3000

HEALTHCHECK CMD wget --quiet --tries=1 --spider http://localhost:3000 || exit 1

CMD ["node", "app.js" 
