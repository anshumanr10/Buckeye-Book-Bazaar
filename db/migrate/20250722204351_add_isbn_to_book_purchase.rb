class AddIsbnToBookPurchase < ActiveRecord::Migration[8.0]
  def change
    add_column :book_purchases, :isbn, :string
  end
end
