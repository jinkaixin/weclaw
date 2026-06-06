VERSION ?= $(shell git rev-parse --abbrev-ref HEAD)-$(shell git rev-parse --short HEAD)

dev:
	air -c .air.toml start

build-linux:
	GOOS=linux GOARCH=amd64 CGO_ENABLED=0 go build -trimpath -ldflags "-s -w -X github.com/fastclaw-ai/weclaw/cmd.Version=$(VERSION)" -o weclaw_linux_amd64 .