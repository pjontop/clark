class CreateIdentities < ActiveRecord::Migration[8.1]
  def change
    return if table_exists?(:identities)

    create_table :identities do |t|
      t.string :email_address, null: false

      t.timestamps
    end

    add_index :identities, :email_address, unique: true
  end
end
