#Created by Sam cubberly 7/19/2025
#Intention of showing all books that have been purchased

class BookPurchasesController < ApplicationController
  def new
  end

  #Variables so I can show the purchase
  def index
	@book_purchases = BookPurchase.all
  end

end
