class Person < ApplicationRecord
    has_many :loans, dependent: :destroy
    has_many :loans, dependent: :restrict_with_error
    has_many :books, through: :loans

    validates :name, presence: true
    validates :email, presence: true

    validates :name, uniqueness: { scope: :email, message: "já está cadastrada com este email" }
end
