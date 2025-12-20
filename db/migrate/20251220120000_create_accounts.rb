class CreateAccounts < ActiveRecord::Migration[8.1]
  def change
    return if table_exists?(:accounts)

    create_table :accounts do |t|
      t.bigint :external_account_id, null: false
      t.string :name, null: false

      t.timestamps
    end

    add_index :accounts, :external_account_id, unique: true
  end
end
