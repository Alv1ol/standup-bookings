FROM golang:1.27.4-alpine3.24 AS builder

WORKDIR /app

COPY go.mod go.sum ./
RUN go mod download

COPY . .
RUN CGO_ENABLED=0 GOOS=linux go build -o /app/cmd/standupbookings ./cmd/standupbookings

FROM alpine:3.24

RUN apk --no-cache add ca-certificates tzdata

WORKDIR /app
COPY --from=builder /app/cmd/standupbookings /app

EXPOSE 8080
CMD ["./standupbookings"]