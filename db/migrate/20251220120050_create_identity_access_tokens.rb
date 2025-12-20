class CreateIdentityAccessTokens < ActiveRecord::Migration[8.1]
  def change
    return if table_exists?(:identity_access_tokens)

    create_table :identity_access_tokens do |t|
      t.references :identity, null: false, foreign_key: true

      t.string :token, null: false
      t.string :permission, null: false, default: "read"

      t.timestamps
    end

    add_index :identity_access_tokens, :token, unique: true
  end
end
