class CreateAppointments < ActiveRecord::Migration[8.1]
  def change
    create_table :appointments do |t|
      t.references :provider, null: false, foreign_key: true
      t.references :patient, null: false, foreign_key: true
      t.datetime :scheduled_at, null: false
      t.string :status, default: "scheduled", null: false
      t.text :notes

      t.timestamps
    end

    add_index :appointments, [ :provider_id, :scheduled_at ]
    add_index :appointments, [ :patient_id, :scheduled_at ]
  end
end
