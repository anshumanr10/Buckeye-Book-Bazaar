class RemoveUserFromWishlists < ActiveRecord::Migration[8.0]
  def change
    remove_column :wishlists, :user, :string
  end
end
