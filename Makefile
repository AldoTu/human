.PHONY: server start dev test db-migrate db-reset help

# Ejecutar el servidor Rails en modo desarrollo
server:
	rails s -b 0.0.0.0

# Alias para server
start: server

# Ejecutar en modo desarrollo con logs detallados
dev:
	rails s -b 0.0.0.0 -e development

# Ejecutar tests
test:
	rails test

# Ejecutar migraciones de base de datos
db-migrate:
	rails db:migrate

# Resetear base de datos (cuidado en producción)
db-reset:
	rails db:drop db:create db:migrate db:seed

# Mostrar ayuda
help:
	@echo "Comandos disponibles:"
	@echo "  make server    - Ejecutar servidor Rails (rails s -b 0.0.0.0)"
	@echo "  make start     - Alias para server"
	@echo "  make dev       - Ejecutar servidor en modo desarrollo"
	@echo "  make test      - Ejecutar tests"
	@echo "  make db-migrate - Ejecutar migraciones"
	@echo "  make db-reset  - Resetear base de datos"
	@echo "  make help      - Mostrar esta ayuda"
