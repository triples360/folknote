class CreateAccessControls < ActiveRecord::Migration[8.1]
  def change
    create_table :access_controls do |t|
      t.references :page, null: false, foreign_key: true
      t.references :user, null: false, foreign_key: true
      t.integer :access_type

      t.timestamps
    end
  end
end
