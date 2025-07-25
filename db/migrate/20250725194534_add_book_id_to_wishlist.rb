class AddBookIdToWishlist < ActiveRecord::Migration[8.0]
  def change
    add_column :wishlists, :book_id, :integer
  end
end
