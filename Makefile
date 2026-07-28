
ROOT := $(CURDIR)

COMPOSE=docker compose \
	-f $(ROOT)/compose.yml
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