class CreateLabOrders < ActiveRecord::Migration[8.1]
  def change
    create_table :lab_orders do |t|
      t.references :patient, null: false, foreign_key: true
      t.references :provider, null: false, foreign_key: true
      t.text :ordered_tests
      t.string :priority
      t.text :order_notes
      t.string :status

      t.timestamps
    end
  end
end
