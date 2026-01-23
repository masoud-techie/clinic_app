class CreatePatientProfiles < ActiveRecord::Migration[8.1]
  def change
    create_table :patient_profiles do |t|
      t.references :user, null: false, foreign_key: true
      t.string :full_name
      t.date :dob
      t.string :gender
      t.string :phone
      t.text :address
      t.string :emergency_contact
      t.string :emergency_phone
      t.string :insurance_provider

      t.timestamps
    end
  end
end
