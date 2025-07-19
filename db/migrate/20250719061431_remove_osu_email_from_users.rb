class RemoveOsuEmailFromUsers < ActiveRecord::Migration[8.0]
  def change
    remove_column :users, :osu_email, :string
  end
end
