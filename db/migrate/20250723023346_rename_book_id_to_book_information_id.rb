class RenameBookIdToBookInformationId < ActiveRecord::Migration[8.0]
  def change
	rename_column :book_purchases, :book_id, :book_information_id
  end
end
