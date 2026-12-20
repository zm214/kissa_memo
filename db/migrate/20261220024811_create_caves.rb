class CreateCaves < ActiveRecord::Migration[8.0]
  def change
    create_table :caves do |t|
      t.references :user, null: false, foreign_key: true
      t.string :name
      t.string :address
      t.string :business_hours
      t.string :area
      t.string :closed_days
      t.string :description

      t.timestamps
    end
  end
end
