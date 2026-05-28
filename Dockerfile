FROM golang:1.26.3-trixie AS builder
RUN go install github.com/mikefarah/yq/v4@v4.53.2
COPY . /src
WORKDIR /src
RUN make

FROM golang:1.26.3-trixie AS runner
COPY ./cmd /go/cmd
COPY --from=builder /src/web /go/web
WORKDIR /go
CMD [ "go", "run",  "cmd/server/main.go", "--dir", "web/" ]