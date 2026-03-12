class Bookmark < ApplicationRecord
  belongs_to :user

  validates_associated :user
  validates :user, presence: true
  # SECURITY: Scope uniqueness to user_id so each user can bookmark the same ayah independently.
  # The previous global uniqueness constraint was a data integrity bug (IDOR-adjacent):
  # one user's bookmark could prevent another user from bookmarking the same ayah.
  validates :ayah_key, presence: true, uniqueness: { scope: :user_id }, format: { with: %r{[0-9]:[0-9]} }
end
