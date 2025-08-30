class CreateChats < ActiveRecord::Migration[7.2]
  def change
    create_table :chats do |t|
      t.string     :chat_type,   null: false
      t.references :created_by,  null: false, foreign_key: { to_table: :users }
      t.string     :title
      t.boolean    :is_archived, null: false, default: false
      t.timestamps
    end
  end
end
