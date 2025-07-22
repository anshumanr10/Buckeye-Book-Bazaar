class RemoveListingIdFromBookPurchases < ActiveRecord::Migration[8.0]
  def change
    remove_column :book_purchases, :listingid, :integer
  end
end
