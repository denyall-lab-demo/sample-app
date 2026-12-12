# Build: a static binary. Run: distroless, non-root, nothing else in the image.
# Multi-arch (amd64 for servers and CI, arm64 for Apple Silicon laptops): Go
# cross-compiles on the build machine's own platform, so no emulation is needed.
FROM --platform=$BUILDPLATFORM golang:1.23 AS build
ARG TARGETOS TARGETARCH
WORKDIR /src
COPY go.mod ./
COPY *.go ./
ARG VERSION=dev
RUN CGO_ENABLED=0 GOOS=$TARGETOS GOARCH=$TARGETARCH go build -trimpath -ldflags "-s -w -X main.version=${VERSION}" -o /sample-app .

FROM gcr.io/distroless/static-debian12:nonroot
COPY --from=build /sample-app /sample-app
# Numeric, so Kubernetes can verify runAsNonRoot (65532 is distroless "nonroot").
USER 65532:65532
EXPOSE 8080
ENTRYPOINT ["/sample-app"]
