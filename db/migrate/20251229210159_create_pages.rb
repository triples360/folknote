class CreatePages < ActiveRecord::Migration[8.1]
  def change
    create_table :pages do |t|
      t.string :contents
      t.boolean :is_enc

      t.timestamps
    end
  end
end
