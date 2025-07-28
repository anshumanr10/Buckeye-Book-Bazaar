=begin
	Created Sam Cubberly 7/19/2025
	Have a foreign key to the User
		and needs a non-null, unique value for the book
=end
class Wishlist < ApplicationRecord
	belongs_to :user
	belongs_to :book_information

	#Formatting the constraints correctly
	validates :user_id, presence: true
	validates :book_information_id, presence: true, uniqueness: { scope: :user_id, message: "Each user can add a book only once!" }

end
