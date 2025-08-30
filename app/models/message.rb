class Message < ApplicationRecord

  belongs_to :chat

  has_many :message_receipts

end
