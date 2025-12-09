class Article < ApplicationRecord
  belongs_to :user

  
  has_many :comments, dependent: :destroy
  has_one_attached :image
  has_many :taggings, dependent: :destroy
  has_many :tags, through: :taggings

  # Validaciones: título obligatorio (mínimo 5 letras) y contenido obligatorio
  validates :title, presence: true, length: { minimum: 5 }
  validates :content, presence: true

  # Scopes: filtros rápidos para buscar artículos
  # Antes miraba la fecha, ahora mira la columna 'published'
  scope :published, -> { where(published: true) }
  scope :recent, -> { order(created_at: :desc) }
  # Búsqueda insensible a mayúsculas/minúsculas para PostgreSQL
  scope :search_by_title, ->(query) { where("title ILIKE ?", "%#{query}%") }

  # Getter: Convierte las etiquetas en un texto separado por comas para el formulario
  def tag_list
    tags.map(&:name).join(", ")
  end

  # Setter: Recibe el texto del formulario y crea/busca las etiquetas
  def tag_list=(names)
    self.tags = names.split(",").map do |n|
      Tag.where(name: n.strip).first_or_create!
    end
  end
  
end