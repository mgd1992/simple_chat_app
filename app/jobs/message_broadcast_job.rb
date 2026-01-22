class MessageBroadcastJob < ApplicationJob
  queue_as :default

  def perform(message, user)
    chat = message.chat

    html = ApplicationController.render(
      partial: "messages/message",
      locals: { message: message, user: user  }
    )

    ChatChannel.broadcast_to(chat, html: html)
  end
end
