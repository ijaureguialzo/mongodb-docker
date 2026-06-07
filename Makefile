#!make

ifneq (,$(wildcard ./.env))
    include .env
    export
else
$(error No se encuentra el fichero .env)
endif

help: _header
	${info }
	@echo Opciones:
	@echo ----------------------
	@echo build
	@echo start / stop / restart
	@echo workspace
	@echo logs
	@echo stats
	@echo clean
	@echo ----------------------

_header:
	@echo -------
	@echo MongoDB
	@echo -------

_urls: _header
	${info }
	@echo -------------------------------------
	@echo [mongo-express] http://localhost:8081
	@echo -------------------------------------

_start-command:
	@docker compose up -d --remove-orphans

start: _header _start-command _urls

stop:
	@docker compose down

restart: stop start

workspace:
	@docker compose exec -u mongodb mongo /bin/bash

build:
	@docker compose pull
	@docker compose build --pull

logs:
	@docker compose logs mongo

stats:
	@docker stats

clean:
	@docker compose down -v --remove-orphans
