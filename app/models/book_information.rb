class BookInformation < ApplicationRecord

	validates :isbn, presence: true
	validates :title, presence: true
	validates :author, presence: true


	# @edited Sam Cubberly 7/22/2025
	# Created relationships with other tables
	has_many :book_purchases
	has_many :wishlists
	has_many :book_listings
end
