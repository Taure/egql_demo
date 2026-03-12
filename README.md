# egql Demo

A demo [Nova](https://github.com/novaframework/nova) application showing [egql](https://github.com/MarkoMin/egql) GraphQL via [egql_nova](https://github.com/novaframework/egql_nova).

A book catalog API with queries, mutations, aliases, and a GraphiQL IDE.

## Running

```bash
rebar3 shell
```

Visit http://localhost:8080/graphql for GraphiQL.

## Example Queries

```graphql
{
  hello(name: "Erlang")
  books {
    title
    author { name }
  }
}
```

```graphql
mutation {
  addBook(title: "Learn You Some Erlang", authorId: "1") {
    id
    title
    author { name }
  }
}
```

```bash
curl -X POST http://localhost:8080/graphql \
  -H 'Content-Type: application/json' \
  -d '{"query": "{ books { title author { name } } }"}'
```
