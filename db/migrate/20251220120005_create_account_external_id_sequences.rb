class CreateAccountExternalIdSequences < ActiveRecord::Migration[8.1]
  def change
    return if table_exists?(:account_external_id_sequences)

    create_table :account_external_id_sequences do |t|
      t.bigint :value, null: false, default: 0

      t.timestamps
    end
  end
end
