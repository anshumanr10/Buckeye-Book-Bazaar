class AddBookToBookPurchase < ActiveRecord::Migration[8.0]
  def change
    add_column :book_purchases, :book_id, :integer
  end
end
