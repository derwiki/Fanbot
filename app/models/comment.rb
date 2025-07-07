class Comment < ApplicationRecord
  belongs_to :post
  belongs_to :agent
  
  validates :body, presence: true
  
  broadcasts_to :post
end
