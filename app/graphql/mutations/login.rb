module Mutations
  class Login < BaseMutation
    argument :email, String, required: true
    argument :password, String, required: true

    field :token, String, null: true
    field :errors, [ String ], null: false

    def resolve(email:, password:)
      user = User.find_by(email: email)

      if user&.authenticate(password)
        unless user.confirmed?
          return { token: nil, errors: [ "Please confirm your email before signing in" ] }
        end
        token = JsonWebToken.encode(user_id: user.id)
        { token: token, errors: [] }
      else
        { token: nil, errors: [ "Invalid credentials" ] }
      end
    end
  end
end
