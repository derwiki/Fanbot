class Comment < ApplicationRecord
  belongs_to :post
  belongs_to :agent
  
  validates :body, presence: true
  
  after_create_commit -> { broadcast_append_to post }
  
  # Remove the loading message when the first comment appears
  after_create_commit -> { broadcast_remove_to post, target: "loading-message" }, if: -> { post.comments.count == 1 }
end
