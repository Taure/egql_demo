-module(egql_demo_schema).

-export([load/0]).

load() ->
    PrivDir = code:priv_dir(egql_demo),
    {ok, SchemaData} = file:read_file(filename:join(PrivDir, "schema.graphql")),
    Mapping = #{
        scalars => #{default => egql_demo_scalar_resource},
        interfaces => #{default => egql_demo_resolve_resource},
        objects => #{
            'Query' => egql_demo_query_resource,
            'Mutation' => egql_demo_mutation_resource,
            'Book' => egql_demo_book_resource,
            'Author' => egql_demo_author_resource
        }
    },
    ok = graphql:load_schema(Mapping, SchemaData),
    ok = graphql:insert_schema_definition(
        {root, #{query => 'Query', mutation => 'Mutation', interfaces => []}}
    ),
    ok = graphql:validate_schema().
