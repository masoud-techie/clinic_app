class CreateLabTechnicians < ActiveRecord::Migration[8.1]
  def change
    create_table :lab_technicians do |t|
      t.references :user, null: false, foreign_key: true
      t.string :license_number
      t.string :phone
      t.boolean :active

      t.timestamps
    end
  end
end
