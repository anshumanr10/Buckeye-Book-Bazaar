# Author Yunfeng Wang 07/18/2025
# app/controllers/book_informations_controller.rb

class BookInformationController < ApplicationController

  #before_action :prevent_guest_modification, only: [:new, :create, :edit, :update, :destroy]

  #private

  #def prevent_guest_modification
  #  if guest_user?
  #    redirect_to home_path, alert: "Guest users cannot modify content."
  #  end
  #end

  # Display all book records
  def index
    @books = BookInformation.all
    render "book_information_listing/index"
  end

  # display book details
  def show
    @book = BookInformation.find(params[:id])
    render "book_information_listing/show"
  end

  # Render form to create new book
  def new
    @book = BookInformation.new
    render "book_information_listing/new_information"
  end

  # commit new book record
  def create
    @book = BookInformation.new(book_params)
    if @book.save

      # Edit by Oliver, Jump to the new page of the BookListing with the ISBN parameter attached
      # Before was -->
      # redirect_to @book, notice: "Book was successfully created."
      redirect_to new_book_listing_path(isbn: @book.isbn), notice: "Book created! Now add a listing."
    else
      render "book_information_listing/new", status: :unprocessable_entity
    end
  end

  # Render form to edit book
  def edit
    @book = BookInformation.find(params[:id])
    render "book_information_listing/edit"
  end

  # update book information
  def update
    @book = BookInformation.find(params[:id])
    if @book.update(book_params)
      redirect_to @book, notice: "Book was successfully updated."
    else
      render "book_information_listing/edit", status: :unprocessable_entity
    end
  end

  # delete record
  def destroy
    @book = BookInformation.find(params[:id])
    @book.destroy
    redirect_to book_informations_path, notice: "Book was deleted."
  end

  private

  # allow only permitted fields
  def book_params
    params.require(:book_information).permit(:isbn, :title, :author, :genre, :description, :keywords, :categories)
  end
end
