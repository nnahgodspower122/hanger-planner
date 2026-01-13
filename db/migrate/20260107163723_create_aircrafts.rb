class CreateAircrafts < ActiveRecord::Migration[8.1]
  def change
    create_table :aircrafts do |t|
      t.references :aircraft_type, null: false, foreign_key: true
      t.string :tail_number
      t.string :status

      t.timestamps
    end
  end
end
