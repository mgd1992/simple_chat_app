class MessageDestroyBroadcastJob < ApplicationJob
  queue_as :default

  def perform(message_id, chat_id)
    ChatChannel.broadcast_to(
      Chat.find(chat_id),
      { action: "destroy", message_id: message_id }
    )
  end
end
