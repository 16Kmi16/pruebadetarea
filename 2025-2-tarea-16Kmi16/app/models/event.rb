class Event < ApplicationRecord
  belongs_to :calendar
  
  validates :title, presence: true
  # validates :description, presence: true
  validates :date, presence: true
end
