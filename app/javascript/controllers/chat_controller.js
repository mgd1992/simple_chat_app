import { Controller } from "@hotwired/stimulus"
import { subscribeToChat } from "../channels/chat_channel"

export default class extends Controller {
  connect() {
    const chatId = this.element.dataset.chatId
    subscribeToChat(chatId)
  }
}
