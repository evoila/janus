# Changelog

## [0.2.0](https://github.com/evoila/janus/compare/v0.1.0...v0.2.0) (2026-12-15)


### ⚠ BREAKING CHANGES

* the actuator endpoints (health, Prometheus metrics, info, loggers) moved from the application port 8080 to a separate management port, MANAGEMENT_PORT (default 9090). This only affects deployments that reach actuator on port 8080, for example in Kubernetes probes, Prometheus scrape configs or health checks: point them at port 9090, or set MANAGEMENT_PORT. Deployments that already use port 9090 for these are not affected.

### Features

* build multi-arch (amd64/arm64) container images ([#14](https://github.com/evoila/janus/issues/14)) ([044e39c](https://github.com/evoila/janus/commit/044e39ce1ae37f5c43a034b1da105a53ba92e608))
* serve actuator endpoints on a separate management port ([eba36c9](https://github.com/evoila/janus/commit/eba36c99134ee02696c3d7ef405b688614510d6e))


### Bug Fixes

* point the native image healthcheck at the management port ([#37](https://github.com/evoila/janus/issues/37)) ([0444e2e](https://github.com/evoila/janus/commit/0444e2e12a455a3032e33c91dacc8f51ef93e734))
* run the images as a numeric non-root user and lint the Dockerfiles ([#38](https://github.com/evoila/janus/issues/38)) ([1677851](https://github.com/evoila/janus/commit/1677851dafffe7522c70dd854fba01b008233ad6))


### Dependencies

* Update dependency io.opentelemetry.instrumentation:opentelemetry-instrumentation-bom to v2.34.0 ([#5](https://github.com/evoila/janus/issues/5)) ([16ffba0](https://github.com/evoila/janus/commit/16ffba0f92639026e54155a057d488c3573edb6f))
* update eclipse-temurin docker tag to v25.0.5.1_2-jre-jammy ([#2](https://github.com/evoila/janus/issues/2)) ([969fa15](https://github.com/evoila/janus/commit/969fa15ff11cc6a33d368241c5736a415ebe924c))
* update spring boot to v4.2.0 ([#6](https://github.com/evoila/janus/issues/6)) ([0970df9](https://github.com/evoila/janus/commit/0970df94b8f7279b62a47fe11a5e050a888ee106))
