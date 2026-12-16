Doctrine1
=========

About this version
------------------

This is a community driven fork of doctrine 1, as official support has been interrupted long time ago.

**Do not use it for new projects: this version is great to improve existing symfony1 applications using doctrine1, but [Doctrine2](https://www.doctrine-project.org/projects/orm.html) is the way to go today.**


Requirements
------------

PHP 7.4 and up.


Installation
------------

Using [Composer](http://getcomposer.org/doc/00-intro.md) as dependency management:

    composer require friendsofsymfony1/doctrine1 "1.4.*"
    composer install



Tests
-----

### Prerequisites

  * Docker Engine with Compose v2 (`docker compose`)
  * [just](https://github.com/casey/just)

### How to execute tests

    just test               # run tests on PHP 8.5 (default)
    just test 8.4           # run tests on a specific PHP version
    just test-all           # run tests on all supported PHP versions (7.4 - 8.5)
    just clean-images       # remove all locally cached PHP images

Additional arguments are passed to `tests/run.php`.
The MySQL service can be started separately with `just db` when needed.

### When you finish your work day, do not forget to clean up your desk

    just clean


Documentation
-------------

Read the official [doctrine1 documentation](https://web.archive.org/web/20171008235327/http://docs.doctrine-project.org:80/projects/doctrine1/en/latest/en/manual/index.html)


Contributing
------------

You can send pull requests or create an issue.
