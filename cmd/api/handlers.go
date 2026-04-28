package main 

import (
	"log"
	"net/http"
)

func (a *applicationDependencies)helloWorldHandler(w http.ResponseWriter, r *http.Request)  {
	err := a.writeJSON(w, http.StatusOK, envelope{"message": "Hello, World!"}, nil)
	if err != nil {
		log.Println(err)
		w.WriteHeader(500)
	}
}