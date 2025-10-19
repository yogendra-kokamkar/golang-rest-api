# --- Stage 1: Build the Go binary ---
FROM golang:latest AS builder

# Set Go environment variables
ENV CGO_ENABLED=0 GOOS=linux GOARCH=amd64

# Set working directory inside container
WORKDIR /app

# Copy go.mod and go.sum files
COPY go.mod go.sum ./

# Download dependencies
RUN go mod download

# Copy the rest of the application source code
COPY . .

# Build the Go app
RUN go build -o app .

# --- Stage 2: Create a minimal final image ---
FROM alpine:latest

# Set working directory
WORKDIR /root/

# Copy binary from builder
COPY --from=builder /app/app .

# Expose port (optional)
EXPOSE 8080

# Command to run the binary
CMD ["./app"]
