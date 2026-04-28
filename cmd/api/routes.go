package main

import (
	"net/http"

	"github.com/julienschmidt/httprouter"
)

func (a *applicationDependencies) routes() http.Handler {
	router := httprouter.New()
	router.NotFound = http.HandlerFunc(a.notFoundResponse)
	router.MethodNotAllowed = http.HandlerFunc(a.methodNotAllowedResponse)
	// router.HandlerFunc(http.MethodGet, "/jobs/status/:id", a.getJobStatusHandler)
	router.HandlerFunc(http.MethodGet, "jobs/status/:id", a.getJobStatusPublicHandler)

	return a.recoverPanic(a.loggingHanler(router))
}
