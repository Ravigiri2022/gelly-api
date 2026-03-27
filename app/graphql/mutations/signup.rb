module Mutations
  class Signup < BaseMutation
    argument :name, String, required: true
    argument :email, String, required: true
    argument :password, String, required: true

    field :user, Types::UserType, null: true
    field :message, String, null: true
    field :errors, [ String ], null: false

    def resolve(name:, email:, password:)
      user = User.new(name: name, email: email, password: password)

      if user.save
        UserMailer.confirmation_email(user).deliver_later
        { user: user, message: "Account created! Please check your email to confirm your account.", errors: [] }
      else
        { user: nil, message: nil, errors: user.errors.full_messages }
      end
    end
  end
end
