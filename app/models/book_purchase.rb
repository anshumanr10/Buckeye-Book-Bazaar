=begin
	Created by Sam Cubberly 7/19/2025
	Model for the table with all historical records of book_listings
=end

class BookPurchase < ApplicationRecord
	#specifying specific foreign keys in User
	belongs_to :buyer, class_name: "User", foreign_key: "buyer_id"
	belongs_to :seller, class_name: "User", foreign_key: "seller_id"

	#looks for book_information id unless:
	belongs_to :book_information
	
	#Added the validations to it
	validates :pickupLocation, presence: true, length: { maximum: 50 }
	validates :buyer_id, presence: true
	validates :seller_id, presence: true
	validates :book_information_id, presence: true
	validates :price, presence: true
end
