class CreateLabReports < ActiveRecord::Migration[8.1]
  def change
    create_table :lab_reports do |t|
      t.references :lab_order, null: false, foreign_key: true
      t.references :lab_technician, null: false, foreign_key: true
      t.text :results
      t.text :reference_ranges
      t.string :status
      t.datetime :completed_at

      t.timestamps
    end
  end
end
