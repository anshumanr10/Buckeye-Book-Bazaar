class AddBookInformationIdToWishlist < ActiveRecord::Migration[8.0]
  def change
    add_column :wishlists, :book_information_id, :integer
  end
end
