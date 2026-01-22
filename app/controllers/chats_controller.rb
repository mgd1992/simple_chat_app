class ChatsController < ApplicationController
  before_action :authenticate_user!

  def index
    @chats = Chat.all
    @user = current_user
  end

  def show
    @chat = Chat.find(params[:id])
    @messages = @chat.messages.includes(:user)
    @message = Message.new
  end

  def new
    @chat = Chat.new
  end

  def create
    @chat = Chat.new(chat_params)
    if @chat.save
      redirect_to @chat, notice: "Sala creada exitosamente"
    else
      render :new, alert: "No se pudo crear la sala"
    end
  end

  def destroy
    @chat = Chat.find(params[:id])
    @chat.destroy
    redirect_to chats_path
  end

  private

  def chat_params
    params.require(:chat).permit(:name)
  end
end
