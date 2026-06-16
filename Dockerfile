# Stage 1: Build Stage
FROM golang:1.22.5 AS base

WORKDIR /app

COPY go.mod ./

RUN go mod download

COPY . .

# Fix — Static binary, no GLIBC needed

RUN CGO_ENABLED=0 GOOS=linux go build -o main .

# Stage 2 : Final Production Stage

FROM gcr.io/distroless/static-debian11

COPY --from=base /app/main .

COPY --from=base /app/static ./static

EXPOSE 8080

CMD ["./main"]