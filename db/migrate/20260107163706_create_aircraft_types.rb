class CreateAircraftTypes < ActiveRecord::Migration[8.1]
  def change
    create_table :aircraft_types do |t|
      t.string :manufacturer
      t.string :model
      t.float :length
      t.float :wingspan
      t.text :svg_shape

      t.timestamps
    end
  end
end
