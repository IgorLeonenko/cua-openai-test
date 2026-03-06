# Prototype Storefront

Rails 8 storefront prototype built with Turbo, Stimulus, Tailwind, and PostgreSQL.

## What this repo is

- A UI prototype you can push to GitHub
- A Rails app with GitHub Actions CI
- Not a hosted deployment setup yet

GitHub Actions here is used for CI only: linting, security checks, and tests.

## Stack

- Ruby `3.3.5`
- Rails `8`
- PostgreSQL
- Turbo + Stimulus
- Tailwind CSS

## Local setup

Default PostgreSQL settings:

- Host: `127.0.0.1`
- Port: `5432`
- User: `postgres`
- Development DB: `cua_openai_test_development`
- Test DB: `cua_openai_test_test`

Optional environment variables:

- `POSTGRES_HOST`
- `POSTGRES_PORT`
- `POSTGRES_USER`
- `POSTGRES_PASSWORD`
- `POSTGRES_DEVELOPMENT_DB`
- `POSTGRES_TEST_DB`
- `POSTGRES_PRODUCTION_DB`
- `POSTGRES_CACHE_DB`
- `POSTGRES_QUEUE_DB`
- `POSTGRES_CABLE_DB`

Install and run:

```sh
bundle install
bin/rails db:prepare
bin/dev
```

## CI

The workflow in [.github/workflows/ci.yml](/Users/leon/projects/pet_projects/cua-openai-test/.github/workflows/ci.yml) runs:

- `rubocop`
- `brakeman`
- `importmap audit`
- Rails tests against PostgreSQL

There is no deploy job and no hosting target configured.
