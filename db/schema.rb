# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[7.2].define(version: 2025_08_30_135833) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "plpgsql"

  create_table "chat_participants", force: :cascade do |t|
    t.bigint "chat_id", null: false
    t.bigint "user_id", null: false
    t.string "role", default: "MEMBER", null: false
    t.datetime "joined_at", null: false
    t.datetime "left_at"
    t.datetime "mute_until"
    t.integer "last_read_message_seq", default: 0, null: false
    t.boolean "is_pinned", default: false, null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["chat_id"], name: "index_chat_participants_on_chat_id"
    t.index ["user_id"], name: "index_chat_participants_on_user_id"
  end

  create_table "chats", force: :cascade do |t|
    t.string "chat_type", null: false
    t.bigint "created_by_id", null: false
    t.string "title"
    t.boolean "is_archived", default: false, null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["created_by_id"], name: "index_chats_on_created_by_id"
  end

  create_table "message_receipts", force: :cascade do |t|
    t.bigint "chat_id", null: false
    t.integer "message_seq", null: false
    t.bigint "user_id", null: false
    t.string "status", default: "DELIVERED", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["chat_id", "message_seq"], name: "index_message_receipts_on_chat_id_and_message_seq", unique: true
    t.index ["chat_id"], name: "index_message_receipts_on_chat_id"
    t.index ["user_id"], name: "index_message_receipts_on_user_id"
  end

  create_table "messages", force: :cascade do |t|
    t.bigint "chat_id", null: false
    t.bigint "sender_id_id", null: false
    t.integer "seq", null: false
    t.text "body", null: false
    t.datetime "deleted_at"
    t.string "message_type", default: "USER", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["chat_id", "seq"], name: "index_messages_on_chat_id_and_seq", unique: true
    t.index ["chat_id"], name: "index_messages_on_chat_id"
    t.index ["sender_id_id"], name: "index_messages_on_sender_id_id"
  end

  create_table "users", force: :cascade do |t|
    t.string "first_name", null: false
    t.string "last_name", null: false
    t.string "email", null: false
    t.string "phone"
    t.string "display_name", null: false
    t.string "status", default: "ACTIVE", null: false
    t.string "profile_picture_url"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  add_foreign_key "chat_participants", "chats"
  add_foreign_key "chat_participants", "users"
  add_foreign_key "chats", "users", column: "created_by_id"
  add_foreign_key "message_receipts", "chats"
  add_foreign_key "message_receipts", "users"
  add_foreign_key "messages", "chats"
  add_foreign_key "messages", "users", column: "sender_id_id"
end
