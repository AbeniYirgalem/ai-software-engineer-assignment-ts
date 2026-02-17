# AI Experts Assignment (JS/TS)

## Project Title

AI Experts Assignment: TypeScript HTTP client and tests

## Description

Small TypeScript/Node.js project focused on a minimal HTTP client plus token utilities, with a lightweight test suite to demonstrate reliable local and Dockerized runs.

## Tech Stack

- TypeScript
- Node.js
- npm
- Vitest (test runner)
- Docker

## Installation & Running Tests Locally

1. Install dependencies:

```bash
npm install
```

2. Run the test suite:

```bash
npm test
```

## Running Tests with Docker

1. Build the image (installs dependencies inside the container):

```bash
docker build -t ai-assignment .
```

2. Run the tests in the container (default CMD is `npm test`):

```bash
docker run --rm ai-assignment
```

## Project Structure

- Dockerfile — builds a non-interactive test runner image
- package.json — pinned dependencies and npm scripts
- tsconfig.json — TypeScript configuration
- src/httpClient.ts — lightweight HTTP client
- src/tokens.ts — token helper utilities
- tests/httpClient.test.ts — coverage for HTTP client behavior
- tests/dummy.test.ts — placeholder sanity test
- EXPLANATION.md — summary of bug, fix, and coverage notes
- README.md — this guide

