class AddBookInformationIdToBookListing < ActiveRecord::Migration[8.0]
  def change
    add_column :book_listings, :book_information_id, :integer
  end
end
