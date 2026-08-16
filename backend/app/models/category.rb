class Category < ApplicationRecord
  has_many :expenses, dependent: :destroy
  
  before_validation :assign_default_emoji
  validates :name, presence: true, uniqueness: { case_sensitive: false }
  validates :emoji, length: { maximum: 8 }, allow_blank: true

  private

  def assign_default_emoji
    self.emoji = "📦" if emoji.blank?
  end
end
