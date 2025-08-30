class CreateMessages < ActiveRecord::Migration[7.2]
  def change
    create_table :messages do |t|
      t.references :chat, null: false, foreign_key: true
      t.references :sender_id, null: false, foreign_key: { to_table: :users }
      t.integer    :seq, null: false
      t.text       :body, null: false
      t.datetime   :deleted_at
      t.string     :message_type, null: false, default: 'USER'
      t.timestamps
    end

    add_index :messages, [:chat_id, :seq], unique: true
  end
end
