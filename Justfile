defaultPhp := "8.5"

# List available commands.
list:
    @just --list

# Build the PHP image for the selected version.
[arg('php', pattern='\d+\.\d+', help='PHP version in major.minor format')]
build php=defaultPhp *args:
    PHP_VERSION="{{php}}" docker compose build php {{args}}

[arg('php', pattern='\d+\.\d+', help='PHP version in major.minor format')]
build-no-cache php=defaultPhp *args:
    PHP_VERSION="{{php}}" docker compose build --no-cache php {{args}}

# Build the selected image only if it is not present locally.
[arg('php', pattern='\d+\.\d+', help='PHP version in major.minor format')]
ensureImage php=defaultPhp:
    @docker image inspect "doctrine1-php:{{php}}-alpine" >/dev/null 2>&1 \
    || PHP_VERSION="{{php}}" docker compose build php

# Run the test suite. Extra arguments are passed to tests/run.php.
[arg('php', pattern='\d+\.\d+', help='PHP version in major.minor format')]
test php=defaultPhp *args: (ensureImage php)
    PHP_VERSION="{{php}}" docker compose run --rm php php run.php -- {{args}}

# Run the test suite on every supported PHP version.
test-all: \
    (test "7.4") \
    (test "8.0") \
    (test "8.1") \
    (test "8.2") \
    (test "8.3") \
    (test "8.4") \
    (test "8.5") \
    (test "8.6")

# Open a shell inside the selected PHP container.
[arg('php', pattern='\d+\.\d+', help='PHP version in major.minor format')]
shell php=defaultPhp: (ensureImage php)
    PHP_VERSION="{{php}}" docker compose run --rm php sh

# Print PHP version and loaded extensions inside the selected PHP image.
[arg('php', pattern='\d+\.\d+', help='PHP version in major.minor format')]
php-info php=defaultPhp: (ensureImage php)
    PHP_VERSION="{{php}}" docker compose run --rm php sh -c 'php -v && php -m'

# Start MySQL and wait until it is healthy.
db:
    docker compose up -d --wait db

# Remove all locally cached PHP images.
@clean-images:
    -docker image rm "doctrine1-php:7.4-alpine"
    -docker image rm "doctrine1-php:8.0-alpine"
    -docker image rm "doctrine1-php:8.1-alpine"
    -docker image rm "doctrine1-php:8.2-alpine"
    -docker image rm "doctrine1-php:8.3-alpine"
    -docker image rm "doctrine1-php:8.4-alpine"
    -docker image rm "doctrine1-php:8.5-alpine"
    -docker image rm "doctrine1-php:8.6-alpine"

# Stop all containers and remove volumes.
clean:
    docker compose down --remove-orphans --volumes
