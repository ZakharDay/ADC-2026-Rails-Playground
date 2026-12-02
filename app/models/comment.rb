class Comment < ApplicationRecord
  belongs_to :post
  belongs_to :user

  has_many :replies, class_name: "Comment", foreign_key: "comment_id", dependent: :destroy
  belongs_to :comment, optional: true

  after_create :increase_couter
  after_destroy :decrease_couter

  def increase_couter
    comments_couter = post.comments_counter
    post.update_attribute(:comments_counter, comments_couter + 1)
  end

  def decrease_couter
    comments_couter = post.comments_counter
    post.update_attribute(:comments_counter, comments_couter - 1)
  end

end
