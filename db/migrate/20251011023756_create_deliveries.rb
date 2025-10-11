class CreateDeliveries < ActiveRecord::Migration[8.0]
  def change
    create_table :deliveries do |t|
      t.string  :sender_name
      t.string  :recipient_name
      t.string  :origin_cep,      null: false
      t.string  :destination_cep, null: false
      t.decimal :weight_kg,       null: false, precision: 6, scale: 2
      t.string  :modality,        null: false
      t.string  :currency,        null: false, default: 'BRL'
      t.integer :price_cents,     null: false

      t.timestamps
    end
  end
end
