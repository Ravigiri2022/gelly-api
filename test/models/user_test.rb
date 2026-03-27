require "test_helper"

class UserTest < ActiveSupport::TestCase
  test "valid user" do
    user = User.new(name: "Ravi", email: "ravi@test.com", password: "123456")
    assert user.valid?
  end

  test "invalid without email" do
    user = User.new(name: "Ravi", password: "123456")
    assert_not user.valid?
  end
end
