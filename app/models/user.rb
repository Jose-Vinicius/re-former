class User < ApplicationRecord
    validates :username, presence: true, length: { minimum: 3, maximum: 20 }, uniqueness: true
    validates :email, uniqueness: true, presence: true, format: { with: URI::MailTo::EMAIL_REGEXP }
    validates :password, presence: true, length: { minimum: 6, maximum: 20 }
end
