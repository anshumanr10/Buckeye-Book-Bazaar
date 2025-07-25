class TransactionHistory < ApplicationRecord
  belongs_to :user                    # seller
  belongs_to :buyer, class_name: "User"
  has_one_attached :picture
end
