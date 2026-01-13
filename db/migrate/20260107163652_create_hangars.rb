class CreateHangars < ActiveRecord::Migration[8.1]
  def change
    create_table :hangars do |t|
      t.string :name
      t.float :width
      t.float :height
      t.text :svg_layout

      t.timestamps
    end
  end
end
