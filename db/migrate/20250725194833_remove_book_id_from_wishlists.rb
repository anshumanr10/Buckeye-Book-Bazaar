class RemoveBookIdFromWishlists < ActiveRecord::Migration[8.0]
  def change
    remove_column :wishlists, :book_id, :integer
  end
end
