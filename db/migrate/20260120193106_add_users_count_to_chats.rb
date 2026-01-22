class AddUsersCountToChats < ActiveRecord::Migration[7.1]
  def change
    add_column :chats, :users_count, :integer, default: 1
  end
end
