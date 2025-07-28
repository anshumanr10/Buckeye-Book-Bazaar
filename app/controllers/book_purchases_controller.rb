#Created by Sam cubberly 7/19/2025
#Intention of showing all books that have been purchased
#Edited by Oliver Shen 7/25/2025

class BookPurchasesController < ApplicationController

  # @author Sam Cubberly
  # Created a new BookPurchase object
  def new
	@book_purchase = BookPurchase.new
  end

  #Variables so I can show the purchase
	#Edited by Oliver Shen 7/25/2025
	def index
		@sold_books = BookPurchase.where(seller_id: current_user.id)
		@bought_books = BookPurchase.where(buyer_id: current_user.id)
	end

  # @author Sam Cubberly
  # Shows a single purchase
  def show
	@book_purchase = BookPurchase.find(params[:id])
	if @book_purchase.nil?
		redirect_to action: :index
	end
  end

  # @author Sam Cubberly
  # Fills in the created object
  def create
	@book_purchase = BookPurchase.new(book_purchase_params)
	if @book_purchase.save
		redirect_to @book_purchase, notice: "Success!"
	else
		render :new
	end
  end

  # @author Sam Cubberly
  # Deletes a book_purchase entry by ID
  def destroy
	book_purchase = BookPurchase.find(params[:id])
	book_purchase.destroy
  end

  # @author Sam Cubberly
  # used to determine if the parameters are holding the right values
  private
  def book_purchase_params
	params.require(:book_purchase).permit(:price, :book_information_id, :pickupLocation, :buyer_id, :seller_id )
  end
end
