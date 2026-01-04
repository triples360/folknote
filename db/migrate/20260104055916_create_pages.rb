class CreatePages < ActiveRecord::Migration[8.1]
  def change
    create_table :pages do |t|
      t.references :user, null: false, foreign_key: true
      t.string :title
      t.string :contents
      t.boolean :is_enc

      t.timestamps
    end
  end
end
