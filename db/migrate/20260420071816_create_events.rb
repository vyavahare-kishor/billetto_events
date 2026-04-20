class CreateEvents < ActiveRecord::Migration[8.1]
  def change
    create_table :events do |t|
      t.string :billetto_id
      t.string :title
      t.text :description
      t.string :url
      t.string :image_link
      t.datetime :startdate
      t.datetime :enddate
      t.string :state
      t.string :kind
      t.boolean :availability
      t.string :organiser_name
      t.string :city
      t.string :country
      t.string :country_code
      t.integer :price_in_cents
      t.string :currency
      t.string :category

      t.timestamps
    end

    add_index :events, :billetto_id, unique: true
    add_index :events, :startdate
    add_index :events, :state
  end
end
