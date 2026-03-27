module GraphqlHelper
  def execute_query(query, variables: {}, headers: {})
    post "/graphql", params: {
      query: query,
      variables: variables
    }, headers: headers

    JSON.parse(response.body)
  end
end
