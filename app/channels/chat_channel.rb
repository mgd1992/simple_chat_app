class ChatChannel < ApplicationCable::Channel

  def subscribed
    chat = Chat.find(params[:chat_id])
    stream_for chat

    @chat_user_count ||= 0
    @chat_user_count += 1

    broadcast_user_count
  end

  def unsubscribed
    @chat_user_count -= 1 if @chat_user_count > 0
    broadcast_user_count
  end

  private

  def broadcast_user_count
    ChatChannel.broadcast_to(@chat, { users_count: @chat_user_count })
  end

end
