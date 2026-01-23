class CreateProviders < ActiveRecord::Migration[8.1]
  def change
    create_table :providers do |t|
      t.references :user, null: false, foreign_key: true
      t.string :provider_type
      t.string :license_number
      t.string :specialty
      t.string :phone
      t.boolean :active

      t.timestamps
    end
  end
end
