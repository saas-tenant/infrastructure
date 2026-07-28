
ROOT := $(CURDIR)

COMPOSE=docker compose \
	--env-file $(ROOT)/.env \
	-f $(ROOT)/compose/compose.yml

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