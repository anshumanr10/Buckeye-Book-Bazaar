# Author Yunfeng Wang 07/18/2025
# app/controllers/book_informations_controller.rb

class BookInformationController < ApplicationController
  # before_action :prevent_guest_modification, only: [:new, :create, :edit, :update, :destroy]

  # private

  # def prevent_guest_modification
  #  if guest_user?
  #    redirect_to home_path, alert: "Guest users cannot modify content."
  #  end
  # end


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
    @book = BookInformation.new(isbn: params[:isbn]) # Edited by Oliver with (isbn: params[:isbn]),
    @listing_id = params[:listing_id] # make sure the isbn is the same when cresting listing and book information.
    render "book_information_listing/new_information"
  end

  # commit new book record
  def create
    @book = BookInformation.new(book_params)
    if @book.save

      # Edit by Oliver, Jump to the book details page
      # Before was -->
      # redirect_to @book, notice: "Book was successfully created."
      if params[:listing_id].present?
        redirect_to book_listing_path(params[:listing_id]), notice: "Book created and listing completed!"
      else
        redirect_to books_home_path, notice: "Book information created."
      end
    else
      render "book_information_listing/new_information", status: :unprocessable_entity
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
