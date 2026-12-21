class Note < ApplicationRecord
  belongs_to :user

  validates_associated :user
  validates :user, presence: true
  validates :text, presence: true
  validates :ayah_key, presence: true, uniqueness: true, format: { with: %r{\A[0-9]+:[0-9]+\z} }
end
