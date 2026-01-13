class CreateHangarPositions < ActiveRecord::Migration[8.1]
  def change
    create_table :hangar_positions do |t|
      t.references :hangar, null: false, foreign_key: true
      t.references :aircraft, null: false, foreign_key: true
      t.float :x
      t.float :y
      t.float :rotation
      t.date :start_date
      t.date :end_date

      t.timestamps
    end
  end
end
