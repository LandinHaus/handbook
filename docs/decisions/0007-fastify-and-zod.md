# 0007 Fastify and zod

## Status

Accepted.

## Context

Servers expose JSON over HTTP to web apps and other clients. The contract must be typed in code, published as OpenAPI, and checked for breaking changes.

## Decision

- APIs are REST with OpenAPI. GraphQL appears only as a client of GitHub's API.
- Fastify serves every HTTP API.
- `fastify-type-provider-zod` types routes from zod schemas. `@fastify/swagger` publishes OpenAPI 3.1, and Scalar renders the reference.
- zod is the only schema library. Each contract has one strict schema in a framework-free package.
- The same schema object validates at every boundary: request, response, file and message.
- JSON Schema is generated from zod with `z.toJSONSchema()`, never written by hand.
- Clients call the API through a client generated from the OpenAPI document.
- CI diffs the OpenAPI document with oasdiff and fuzzes the API with Schemathesis.

## Consequences

- One schema change updates types, validation, OpenAPI and the client together.
- Strict objects refuse unknown keys.
- Versioning and deprecation follow [0008](0008-api-versioning.md).

## Rejected

- Hono: a second OpenAPI converter beside the zod type provider.
- NestJS: DTO classes and decorators sit between the schema and the contract.
- A GraphQL server: oasdiff, Schemathesis and the generated client all work from an OpenAPI document.
- tRPC: a TypeScript-only contract that oasdiff and Schemathesis cannot check.
- oRPC: a second contract layer, and a younger project.
- `node:http` with an own router: untyped routes and no OpenAPI.
- TypeBox: weaker typed metadata and less reach through Standard Schema.
- Valibot: its JSON Schema output drops transforms and lives in a separate package.
- An own OpenAPI builder with Ajv: two validators and more own code.
