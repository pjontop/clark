class CreateUsers < ActiveRecord::Migration[8.1]
  def change
    if table_exists?(:users) && !column_exists?(:users, :account_id)
      rename_table :users, :legacy_users
    end

    return if table_exists?(:users)

    create_table :users do |t|
      t.references :account, null: false, foreign_key: true
      t.references :identity, foreign_key: true

      t.string :name, null: false
      t.string :role, null: false, default: "member"
      t.boolean :active, null: false, default: true
      t.datetime :verified_at

      t.timestamps
    end

    add_index :users, %i[account_id identity_id], unique: true, name: "index_fizzy_users_on_account_id_and_identity_id"
    add_index :users, %i[account_id role], name: "index_fizzy_users_on_account_id_and_role"
    add_index :users, :identity_id, name: "index_fizzy_users_on_identity_id"
  end
end
