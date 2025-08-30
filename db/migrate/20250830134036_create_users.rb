class CreateUsers < ActiveRecord::Migration[7.2]
  def change
    create_table :users do |t|
      t.string :first_name,   null: false
      t.string :last_name,    null: false
      t.string :email,        null: false
      t.string :phone
      t.string :display_name, null: false
      t.string :status,       null: false, default: 'ACTIVE'
      t.string :profile_picture_url
      t.string :clerk_id,     null: false
      t.timestamps
    end
  end
end
