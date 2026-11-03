# Blackbox Exporter fixture for Renovate version, digest, and changelog tests.
FROM quay.io/prometheus/blackbox-exporter:v0.29.0@sha256:9613f2884689b6fad9f1939f6a3b0388c93a022cfaededb19545b329b5c83dea

# Missing source metadata: Renovate cannot discover the ORAS changelog.
FROM ghcr.io/oras-project/oras:v1.3.5 AS oras

# Comparison: source metadata lets Renovate retrieve uv release notes.
FROM ghcr.io/astral-sh/uv:0.13.7@sha256:96f40d3904aad8d0bd010539001d36c8e2188b981e1334471a90c4a1d93bb490 AS uv
