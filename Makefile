
ROOT := $(CURDIR)
COMPOSE := docker compose --project-directory $(ROOT) -f $(ROOT)/compose.yml
# COMPOSE=docker compose \
# 	-f $(ROOT)/compose.yml
# 	--env-file $(ROOT)/.env \

up:
	$(COMPOSE) up -d

down:
	$(COMPOSE) down

restart:
	$(COMPOSE) down
	$(COMPOSE) up -d

logs:
	$(COMPOSE) logs -f

ps:
	$(COMPOSE) ps

config:
	$(COMPOSE) config

redis-cli:
	$(COMPOSE) exec redis redis-cli -a $$REDIS_PASSWORD

redis-logs:
	$(COMPOSE) logs -f redis

redis-shell:
	$(COMPOSE) exec redis sh

rabbitmq-logs:
	$(COMPOSE) logs -f rabbitmq

rabbitmq-shell:
	$(COMPOSE) exec rabbitmq sh
	
minio-logs:
	$(COMPOSE) logs -f minio

minio-shell:
	$(COMPOSE) exec minio sh