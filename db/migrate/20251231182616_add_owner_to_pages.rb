class AddOwnerToPages < ActiveRecord::Migration[8.1]
  def change
    add_reference :pages, :user, null: true, foreign_key: { on_delete: :cascade }
  end
end
