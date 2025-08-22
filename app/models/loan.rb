class Loan < ApplicationRecord
  belongs_to :person
  belongs_to :book

  validates :person, presence: true
  validates :book, presence: true
end
