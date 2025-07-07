class Post < ApplicationRecord
  belongs_to :user
  has_many :comments, dependent: :destroy
  
  validates :body, presence: true
  
  after_create_commit :generate_agent_comments
  
  private
  
  def generate_agent_comments
    Agent.find_each do |agent|
      CommentGeneratorJob.perform_later(self, agent)
    end
  end
end
