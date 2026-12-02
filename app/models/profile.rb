class Profile < ApplicationRecord
  belongs_to :user
  has_many :stickers, as: :stickerable
end
