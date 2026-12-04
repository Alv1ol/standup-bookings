include .env
export

export PROJECT_ROOT = ${shell pwd}

up:
	@docker compose up --build -d

down:
	@docker compose down

cleanup:
	@read -p "Очистить все volume файлы окружения? Опастность утраты данных. [y/N]: " ans; \
	if [ "$$ans" == "y" ]; then \
		docker compose down -v && \
		echo "Файлы окружения очищены"; \
	else \
		echo "Очистка окружения отменена"; \
	fi

check:
	@docker compose ps -a

migrate-up:
	@make migrate-action action=up

migrate-down:
	@make migrate-action action=down

go-version:
	@docker run --rm -it golang:1.27.4-alpine3.24 go version