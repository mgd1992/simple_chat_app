import consumer from "./consumer"

const chatElement = document.getElementById("messages")
const chatId = chatElement.dataset.chatId

consumer.subscriptions.create(
  { channel: "ChatChannel", chat_id: chatId },
  {
    connected() {
      console.log("Conectado al chat", chatId)
    },
    disconnected() { },
    received(data) {
      if (data.action === "destroy") {
        // Eliminar el mensaje del DOM
        const msgEl = document.getElementById(`message_${data.message_id}`)
        if (msgEl) msgEl.remove()
      } else if (data.html) {
        // Insertar nuevo mensaje
        chatElement.insertAdjacentHTML("beforeend", data.html)
        chatElement.scrollTop = chatElement.scrollHeight
      }
      if (data.users_count !== undefined) {
        usersCountBadge.textContent = data.users_count
      }
    }
  }
)
