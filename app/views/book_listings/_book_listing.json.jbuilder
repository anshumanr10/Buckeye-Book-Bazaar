json.extract! book_listing, :id, :isbn, :listing_price, :condition, :user_id, :created_at, :updated_at
json.url book_listing_url(book_listing, format: :json)
