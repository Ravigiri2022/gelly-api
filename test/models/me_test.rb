# test/integration/graphql/me_test.rb
require "test_helper"

class MeTest < ActionDispatch::IntegrationTest
  test "fetch current user with token" do
    user = User.create!(name: "Ravi", email: "ravi@test.com", password: "123456")
    token = JsonWebToken.encode(user_id: user.id)

    query = <<~GQL
      query {
        me {
          id
          email
        }
      }
    GQL

    result = execute_query(
      query,
      headers: { "Authorization" => "Bearer #{token}" }
    )

    assert_equal user.email, result["data"]["me"]["email"]
  end

  test "fails without token" do
    query = <<~GQL
      query {
        me {
          id
        }
      }
    GQL

    result = execute_query(query)

    assert_nil result["data"]["me"]
  end
end
