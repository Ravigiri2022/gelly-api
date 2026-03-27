# test/integration/graphql/signup_test.rb
require "test_helper"

class SignupTest < ActionDispatch::IntegrationTest
  test "user signup" do
    query = <<~GQL
      mutation {
        signup(name: "Ravi", email: "ravi@test.com", password: "123456") {
          token
          errors
        }
      }
    GQL

    result = execute_query(query)

    assert result["data"]["signup"]["token"].present?
    assert_empty result["data"]["signup"]["errors"]
  end
end
