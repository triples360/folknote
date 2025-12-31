class AddTitleToPages < ActiveRecord::Migration[8.1]
  def change
    add_column :pages, :title, :string
  end
end
