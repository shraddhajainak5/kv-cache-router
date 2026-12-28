package main

import (
	"flag"
	"log"
	"net/http"
)

func healthHandler(w http.ResponseWriter, _ *http.Request) {
	w.WriteHeader(http.StatusOK)
	w.Write([]byte("ok"))
}

func main() {
	addr := flag.String("addr", "localhost:8000", "listen address")
	flag.Parse()

	mux := http.NewServeMux()
	mux.HandleFunc("/healthz", healthHandler)

	log.Printf("router listening on %s", *addr)
	log.Fatal(http.ListenAndServe(*addr, mux))
}