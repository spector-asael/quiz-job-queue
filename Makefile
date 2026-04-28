## CMPS3162 Advanced Databases - Quiz Job Queue


include .envrc
## run: run the cmd/api application 
.PHONY: run 
run: 
	@echo 'Running application'
.PHONY: db
db:
	psql ${BANK_DB_DSN}

.PHONY: db/migrations/new 
db/migrations/new: 
	@echo 'Creating migration files for ${name}...'
	migrate create -seq -ext=.sql -dir=./migrations ${name}

.PHONY: db/migrations/up 
db/migrations/up:
	@echo 'Running up migrations...'
	migrate -path ./migrations -database ${BANK_DB_DSN} up 

.PHONY: db/migrations/down 
db/migrations/down:
	@echo 'Reverting all migrations...'
	migrate -path ./migrations -database ${BANK_DB_DSN} down

.PHONY: db/migrations/fix 
db/migrations/fix:
	@echo 'Forcing scehma migrations version to ${version}...'
	migrate -path ./migrations -database ${BANK_DB_DSN} force ${version}
