class RemoveIsbnFromWishlists < ActiveRecord::Migration[8.0]
  def change
    remove_column :wishlists, :isbn, :string
  end
end
