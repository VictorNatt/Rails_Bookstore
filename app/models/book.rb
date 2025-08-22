class Book < ApplicationRecord
    has_many :loans, dependent: :destroy
    has_many :loans, dependent: :restrict_with_error
    has_many :people, through: :loans

    validates :title, presence: true
    validates :author, presence: true
    validates :synopsis, presence: true, length: { minimum: 10 }

    validates :title, uniqueness: { scope: :author, message: "já existe com este autor" }
end

