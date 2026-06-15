default:
    @just --list

setup:
    mix local.hex --force
    mix deps.get

compile:
    mix compile --warnings-as-errors

test:
    mix test

format:
    mix format

check:
    mix format --check-formatted
    mix credo --strict
    mix compile --warnings-as-errors
    mix test

_require-hex-api-key:
    @test -n "$HEX_API_KEY" || (echo "HEX_API_KEY is required" >&2; exit 1)

publish-dry-run:
    mix local.hex --force
    rm -rf .cache/hex-package
    mix hex.build --unpack --output .cache/hex-package

publish: _require-hex-api-key
    mix local.hex --force
    just check
    mix hex.publish
