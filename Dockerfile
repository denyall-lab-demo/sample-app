# Build: a static binary. Run: distroless, non-root, nothing else in the image.
FROM golang:1.23 AS build
WORKDIR /src
COPY go.mod ./
COPY *.go ./
ARG VERSION=dev
RUN CGO_ENABLED=0 go build -trimpath -ldflags "-s -w -X main.version=${VERSION}" -o /sample-app .

FROM gcr.io/distroless/static-debian12:nonroot
COPY --from=build /sample-app /sample-app
USER nonroot:nonroot
EXPOSE 8080
ENTRYPOINT ["/sample-app"]
