class CreateMessageReceipts < ActiveRecord::Migration[7.2]
  def change
    create_table :message_receipts do |t|
      t.references :chat, null: false, foreign_key: true
      t.integer    :message_seq, null: false
      t.references :user, null: false, foreign_key: true
      t.string     :status, null: false, default: 'DELIVERED'
      t.timestamps
    end

    add_index :message_receipts, [:chat_id, :message_seq], unique: true
  end
end
