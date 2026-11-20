# Services API

This repository contains the Go packages and components related to `github.com/veraison/services` API that are utilized by both client and server.

Not to be confused with the Veraison attestation services, which are present at [veraison/services](https://github.com/veraison/services).

[![ci](https://github.com/veraison/servicesapi/actions/workflows/ci.yml/badge.svg)](https://github.com/veraison/servicesapi/actions/workflows/ci.yml)

The [`elm`](elm) package provides a golang API for working with [Endorsement Lifecycle Management (ELM) queries](https://github.com/veraison/docs/tree/main/api/endorsement-provisioning#query-format).

## Compatibility

This implementation is fully compliant with the v0.0.261100 release of `veraison/services`.

## Required Tools

Ensure you have the following tools installed with the specified versions on your machine for everything to work properly:

- **Go**: Version 1.27.1

## Developer Tips

Before requesting a PR (and routinely during the dev/test cycle), you are encouraged to run:
```
make presubmit
```
and check its output to make sure your code coverage figures are in line with the set target and that there are no newly introduced lint problems.

