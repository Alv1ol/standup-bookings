# Этап 1: Сборка бинарника на нужной версии Go
FROM golang:1.27-alpine AS builder

WORKDIR /app

# Сначала качаем зависимости (чтобы Docker кэшировал этот слой)
COPY go.mod go.sum ./
RUN go mod download

# Копируем весь код и собираем статический бинарник
COPY . .
RUN CGO_ENABLED=0 GOOS=linux go build -o /app/server ./cmd/api/main.go

# Этап 2: Финальный лёгкий образ для запуска
FROM alpine:latest

WORKDIR /app
COPY --from=builder /app/server .

EXPOSE 8080
CMD ["./server"]