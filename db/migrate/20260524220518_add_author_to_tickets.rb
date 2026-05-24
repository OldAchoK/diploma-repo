class AddAuthorToTickets < ActiveRecord::Migration[8.1]
  def change
    add_reference :tickets, :author,
      type: :uuid,
      null: false,
      foreign_key: { to_table: :users, on_delete: :cascade }
  end
end
