// sample-app: the smallest service the lab's CI/CD pipeline builds and deploys.
package main

import (
	"encoding/json"
	"log"
	"net/http"
	"os"
)

// version is set at build time: -ldflags "-X main.version=<git sha>".
var version = "dev"

func handler() http.Handler {
	mux := http.NewServeMux()
	mux.HandleFunc("GET /", func(w http.ResponseWriter, r *http.Request) {
		w.Header().Set("Content-Type", "application/json")
		_ = json.NewEncoder(w).Encode(map[string]string{"service": "sample-app", "version": version, "greeting": "hello from our new pull request"})
	})
	mux.HandleFunc("GET /healthz", func(w http.ResponseWriter, r *http.Request) {
		_, _ = w.Write([]byte("ok"))
	})
	return mux
}

func main() {
	addr := ":8080"
	if p := os.Getenv("PORT"); p != "" {
		addr = ":" + p
	}
	log.Printf("sample-app %s listening on %s", version, addr)
	log.Fatal(http.ListenAndServe(addr, handler()))
}
