class Delivery < ApplicationRecord
  # Presença
  validates :origin_cep, :destination_cep, :weight_kg, :modality, :price_cents, :currency, presence: true

  # Numéricos
  validates :price_cents, numericality: { only_integer: true, greater_than_or_equal_to: 0 }
  validates :weight_kg,   numericality: { greater_than: 0 }

  # CEP: exatamente 8 dígitos (sem hífen)
  validates :origin_cep,      format: { with: /\A\d{8}\z/, message: "deve ter 8 d\u00EDgitos num\u00E9ricos" }
  validates :destination_cep, format: { with: /\A\d{8}\z/, message: "deve ter 8 d\u00EDgitos num\u00E9ricos" }

  # Modalidades canônicas (casando com o <select> do front)
  validates :modality, inclusion: { in: %w[motoboy pac sedex], message: "%{value} n\u00E3o \u00E9 permitido" }
end
