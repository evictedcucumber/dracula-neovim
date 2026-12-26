set shell := ["bash", "-euo", "pipefail", "-c"]
set positional-arguments

# List recipes
default:
    @just --list

# Format the Lua files
fmt:
    stylua .

# Check the Lua formatting
lint:
    stylua --check .
