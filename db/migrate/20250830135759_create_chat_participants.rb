class CreateChatParticipants < ActiveRecord::Migration[7.2]
  def change
    create_table :chat_participants do |t|
      t.references :chat,      null: false, foreign_key: true
      t.references :user,      null: false, foreign_key: true
      t.string     :role,      null: false, default: 'MEMBER'
      t.datetime   :joined_at, null: false
      t.datetime   :left_at
      t.datetime   :mute_until
      t.integer    :last_read_message_seq, null: false, default: 0
      t.boolean    :is_pinned, null: false, default: false
      t.timestamps
    end
  end
end
