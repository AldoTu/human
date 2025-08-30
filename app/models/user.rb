class User < ApplicationRecord

  has_many :chat_participants
  has_many :chats, through: :chat_participants

  validates :email, presence: true, length: { maximum: 255 }, format: { with: VALID_EMAIL_REGEX }, uniqueness: { case_sensitive: false }
  validates :display_name, presence: true, length: { maximum: 255 }

end
