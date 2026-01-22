class MessagesController < ApplicationController
  before_action :authenticate_user!

  def create
    @chat = Chat.find(params[:chat_id])
    @message = @chat.messages.new(message_params)
    @message.user = current_user

    if @message.save
      MessageBroadcastJob.perform_later(@message, current_user)

      respond_to do |format|
        format.turbo_stream
        format.html { redirect_to @chat }
      end
    else
      render "chats/show", status: :unprocessable_entity
    end
  end

  def destroy
    chat = Chat.find(params[:chat_id])
    message = chat.messages.find_by(id: params[:id])
    return head :not_found unless message

    message.destroy
    head :ok
  end

  private

  def message_params
    params.require(:message).permit(:content)
  end
end
