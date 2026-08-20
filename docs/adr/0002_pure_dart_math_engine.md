# 2. Pure Dart Math Engine & Headless TDD

* Status: Accepted
* Date: 2026-08-20

## Context
To ensure high test coverage and robust form analysis, I need my angle calculations and finite state machines to be thoroughly tested without dependency on UI rendering or platform channels.

## Decision
I will isolate my vector math utility functions and gesture heuristics into pure Dart modules under `lib/core/math/` and `lib/domain/`.

## Consequences
* **Pros:** I can execute fast, headless unit tests via standard Dart tests (`flutter test`) without rendering widgets or initialising device plugins, allowing me to target complete test coverage on my business logic.
* **Cons:** I must maintain a clear boundary mapping between UI coordinate frames and raw vector spaces.
