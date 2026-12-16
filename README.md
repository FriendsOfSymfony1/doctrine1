# Doctrine1

Community-maintained fork of Doctrine 1.

> **Do not use this project for new applications.** It exists to support existing
> Symfony1 applications using Doctrine1. For new projects, use
> [Doctrine ORM](https://www.doctrine-project.org/projects/orm.html).

## Requirements

- PHP 7.4 or newer (PHP 8.x is supported)

## Installation

Install with [Composer](https://getcomposer.org/):

```bash
composer require friendsofsymfony1/doctrine1 "1.4.*"
composer install
```

## Tests

### Prerequisites

- Docker Engine with the Compose v2 plugin (`docker compose`)
- [just](https://github.com/casey/just)

### Running tests

Run `just` without arguments to list all available commands.

```bash
just                     # list available commands
just test                # run tests on PHP 8.5 (default)
just test 8.4            # run tests on a specific PHP version
just test-all            # run tests on all supported versions (7.4 - 8.5)
just test 8.5 -- -filter Query  # pass arguments to tests/run.php
```

The first test run builds the required PHP image and may require network
access. Subsequent runs reuse the locally cached image.

Additional useful commands:

```bash
just shell 8.5           # open a shell in the PHP container
just php-info 8.5        # show PHP version and loaded extensions
just build 8.5           # rebuild the PHP image
just build-no-cache 8.5  # rebuild the image without Docker cache
just db                  # start MySQL and wait until it is healthy
just clean-images        # remove all locally cached PHP images
just clean               # stop containers and remove volumes
```

The test containers use an Alpine PHP image with PHP 7.4 through 8.5.
MySQL is available as a separate Compose service when needed.

### Cleaning up

Stop all containers and remove volumes when finished:

```bash
just clean
```

To also remove locally cached PHP images:

```bash
just clean-images
```

### Running tests without Docker

Tests can also be run directly with a local PHP 7.4–8.5 installation.
Make sure the required extensions from `composer.json` are enabled,
along with `pdo_sqlite` and `pdo_mysql`:

```bash
composer install --prefer-dist
cd tests
php run.php
```

Arguments supported by `tests/run.php` can be passed directly, for example:

```bash
php run.php -filter Query
```

## Documentation

Read the official
[Doctrine1 documentation](https://web.archive.org/web/20171008235327/http://docs.doctrine-project.org:80/projects/doctrine1/en/latest/en/manual/index.html).

## Contributing

You can send pull requests or create an issue.
