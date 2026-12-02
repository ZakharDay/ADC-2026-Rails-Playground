class Post < ApplicationRecord
  has_many :comments, dependent: :destroy
  has_many :stickers, as: :stickerable
  belongs_to :user

  validates :title, presence: true, length: { minimum: 5 }
  mount_uploader :cover, PostCoverUploader
  
  acts_as_taggable_on :tags
  acts_as_taggable_on :categories

  default_scope { order(created_at: :desc) }
  scope :without_comments, -> { where(comments_counter: 0) }
  scope :with_comments, -> { where("comments_counter > ?", 0) }
end
