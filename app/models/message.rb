class Message < ApplicationRecord
  belongs_to :user
  belongs_to :chat

  after_create_commit { broadcast_message }
  
  after_destroy_commit do
    MessageDestroyBroadcastJob.perform_later(self.id, self.chat_id)
  end

  private

  def broadcast_message
    MessageBroadcastJob.perform_later(self)
  end

end
