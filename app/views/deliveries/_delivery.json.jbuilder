json.extract! delivery, :id, :sender_name, :recipient_name, :origin_cep, :destination_cep, :weight_kg, :modality, :price_cents, :created_at, :updated_at
json.url delivery_url(delivery, format: :json)
