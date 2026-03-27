module Mutations
  class ConfirmEmail < BaseMutation
    argument :token, String, required: true

    field :jwt, String, null: true
    field :errors, [ String ], null: false

    def resolve(token:)
      user = User.find_by(confirmation_token: token)

      if user.nil?
        return { jwt: nil, errors: [ "Invalid confirmation token" ] }
      end

      if user.confirmed?
        return { jwt: nil, errors: [ "Email already confirmed" ] }
      end

      user.confirm!
      { jwt: JsonWebToken.encode(user_id: user.id), errors: [] }
    end
  end
end
