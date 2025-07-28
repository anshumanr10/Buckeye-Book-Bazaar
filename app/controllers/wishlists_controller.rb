#Created Sam Cubberly 7/19/2025
# Used to control how the wishlist is interacted with
# All books that the user wants

class WishlistsController < ApplicationController
  
  # @author Sam Cubberly
  # Created wishlist object
  def new
	@wishlist = Wishlist.new
  end

  #Created By Sam Cubberly 7/19 to show the wishlist
  def index
	@wishlists = Wishlist.all
  end

  # @author Sam Cubberly
  # Finds only the wishlist entries for the current user
  def user
	@wishlists = Wishlist.where( user_id: current_user.id )
  end

  # @author Sam Cubberly
  # Only shows 1 entry
  def show
	@wishlist = Wishlist.find(params[:id])
	@book = BookInformation.find( @wishlist.book_information_id)
	if @wishlist.nil?
		redirect_to action: :index
	end
  end

  # @author Sam Cubberly
  #Created 7/19 to create an entry to the wishlists
  def create
	@wishlist = Wishlist.new(wishlist_params)
	if @wishlist.save
		redirect_to @wishlist, notice: "Success!"
	else
		render :new
	end
  end

  # @author Sam Cubberly
  # Destroys a single entry
  def destroy
	#Destroying the correct entry!
	wishlist = Wishlist.find(params[:id])
	wishlist.destroy
  end

  #Created 7/19 to do parameters
  # Good Source https://guides.rubyonrails.org/form_helpers.html
  private
  def wishlist_params
	params.require(:wishlist).permit(:user_id, :book_information_id)
  end
end
