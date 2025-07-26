class RemoveIsbnFromBookPurchases < ActiveRecord::Migration[7.0]  # 版本号可能不同
  def change
    remove_column :book_purchases, :isbn, :string
  end
end