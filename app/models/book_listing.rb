# @author Oliver Shen 7/19/2025

# app/models/book_listing.rb

# == Model: BookListing
#
# This model represents a listing of a book posted by a user on the Buckeye Book Bazaar platform.
# Each listing includes key information such as the book's ISBN, price, condition, and the user who created it.
#
# Associations:
# - belongs_to :user — each book listing is owned by a single user (seller)
#
# Validations and additional business logic can be added as needed.
class BookListing < ApplicationRecord
  belongs_to :user
end
