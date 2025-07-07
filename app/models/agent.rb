class Agent < ApplicationRecord
  has_many :comments, dependent: :destroy
  
  validates :name, presence: true
  validates :persona_prompt, presence: true
end
