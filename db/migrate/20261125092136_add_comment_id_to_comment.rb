class AddCommentIdToComment < ActiveRecord::Migration[8.1]
  def change
    add_column :comments, :comment_id, :integer
  end
end
