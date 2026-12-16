# Adapt paths and remove absent modules. Each directory contains a justfile.
mod go "packages/api-go"
mod web "packages/web"

default:
    @just --list

setup: go::setup web::setup

check: go::check web::check
