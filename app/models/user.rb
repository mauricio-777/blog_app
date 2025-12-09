class User < ApplicationRecord
  include Devise::JWT::RevocationStrategies::JTIMatcher

  enum :role, { user: 0, moderator: 1, admin: 2 }

  after_initialize :set_default_role, if: :new_record?

  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable,
         :jwt_authenticatable, jwt_revocation_strategy: self

  has_many :articles, dependent: :destroy
  has_many :comments, dependent: :destroy
  
  validates :email, presence: true, uniqueness: { case_sensitive: false }
  validates :role, presence: true

  # --- AGREGA ESTE BLOQUE PRIVADO AL FINAL ---
  private

  def set_default_role
    self.role ||= :user
  end
end