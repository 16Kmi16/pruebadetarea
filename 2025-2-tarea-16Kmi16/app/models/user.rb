class User < ApplicationRecord
  has_many :subscriptions, dependent: :destroy
  has_many :calendars, through: :subscriptions
  
  validates :name, presence: true
  validates :email, presence: true
end
