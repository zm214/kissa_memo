class CreateReviews < ActiveRecord::Migration[8.0]
  def change
    create_table :reviews do |t|
      t.references :user, null: false, foreign_key: true
      t.references :cafe, null: false, foreign_key: true
      t.integer :rating, null: false
      t.integer :solo_friendry, null: false
      t.integer :quentness, null: false
      t.integer :stay_confort, null: false
      t.integer :work_friendry, null: false
      t.integer :friend_friendry, null: false
      t.string :recommended_menu
      t.text :comment, null: false
      t.date :visited_on

      t.timestamps
    end
  end
end
