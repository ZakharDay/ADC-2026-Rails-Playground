class Sticker < ApplicationRecord
  belongs_to :stickerable, polymorphic: true
end
