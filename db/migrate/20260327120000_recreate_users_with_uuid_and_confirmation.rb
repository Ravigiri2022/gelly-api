class RecreateUsersWithUuidAndConfirmation < ActiveRecord::Migration[8.1]
  def change
    enable_extension "pgcrypto" unless extension_enabled?("pgcrypto")

    drop_table :users

    create_table :users, id: :uuid, default: -> { "gen_random_uuid()" } do |t|
      t.string :name
      t.string :email, null: false
      t.string :password_digest
      t.string :confirmation_token
      t.datetime :confirmed_at
      t.datetime :confirmation_sent_at
      t.timestamps
    end

    add_index :users, :email, unique: true
    add_index :users, :confirmation_token, unique: true
  end
end
