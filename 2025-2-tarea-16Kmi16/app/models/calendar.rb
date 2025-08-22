class Calendar < ApplicationRecord
  has_many :events, dependent: :destroy
  has_many :subscriptions, dependent: :destroy
  has_many :users, through: :subscriptions
  
  validates :name, presence: true
  validates :description, presence: true
end
