class CreateTransactionHistories < ActiveRecord::Migration[8.0]
  def change
    create_table :transaction_histories do |t|
      t.string :isbn
      t.decimal :listing_price
      t.string :condition
      t.string :picture
      t.references :user, null: false, foreign_key: true
      t.references :buyer, null: false, foreign_key: { to_table: :users }

      t.timestamps
    end
  end
end