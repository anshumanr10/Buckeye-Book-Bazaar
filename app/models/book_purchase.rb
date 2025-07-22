=begin
	Created by Sam Cubberly 7/19/2025
	Needs listing, pickuplocation, buyerName to all be non-null
		buyername and pickuplocation don't need to be unique
=end

class BookPurchase < ApplicationRecord
	#belongs_to :book_listing

	#Added the validations to it
	validates :listingid, presence: true, uniqueness: true
	validates :pickupLocation, presence: true, length: { maximum: 50 }
	validates :buyer, presence: true
end
