class TransactionHistoriesController < ApplicationController
  def index
    @sold_books = TransactionHistory.where(user_id: current_user.id) || []
    @bought_books = TransactionHistory.where(buyer_id: current_user.id) || []
  end

  def show
    @transaction = TransactionHistory.find(params[:id])
  end

end
