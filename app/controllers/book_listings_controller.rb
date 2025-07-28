# @author Oliver Shen 7/19/2025
class BookListingsController < ApplicationController
  before_action :set_book_listing, only: %i[ show edit update destroy ]

  # GET /book_listings
  # @edited Sam Cubberly - allowed listings page to changed based on a search through book_info or wishlist
  def index
  @book_listings = (params.include? :book_information_id) ?
    BookListing.where(book_information_id: params[:book_information_id]) : BookListing.all
  end

  # GET /book_listings/1
  def show
    @book_listing = BookListing.find(params[:id])
    @book_info = BookInformation.find_by(isbn: @book_listing.isbn)
  end

  # GET /book_listings/new
  def new
    @book_listing = BookListing.new
    @book_listing.isbn = params[:isbn] if params[:isbn].present?
  end

  # GET /book_listings/1/edit
  def edit
  end

  # POST /book_listings
  def create
    @book_listing = BookListing.new(book_listing_params)
    @book_listing.user_id = current_user.id

    if @book_listing.save
      if BookInformation.exists?(isbn: @book_listing.isbn)
        redirect_to @book_listing, notice: "Listing created successfully!"
      else
        redirect_to new_book_information_path(listing_id: @book_listing.id, isbn: @book_listing.isbn),
                    alert: "Listing created, but book information is missing. Please fill it out."
      end
    else
      render :new, status: :unprocessable_entity
    end
  end

  # PATCH/PUT /book_listings/1
  def update
    respond_to do |format|
      if @book_listing.update(book_listing_params)
        format.html { redirect_to @book_listing, notice: "Book listing was successfully updated." }
        format.json { render :show, status: :ok, location: @book_listing }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @book_listing.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /book_listings/1
  def destroy
    @book_listing = BookListing.find(params[:id])
    @book_listing.destroy
    redirect_to book_listings_path, notice: "Delete success"
  end

  def complete_transaction
    book = BookListing.find(params[:id])
    book_info = BookInformation.find_by(isbn: book.isbn)

    if book_info.nil?
      redirect_to book_listings_path, alert: "Book information not found. Please make sure it exists."
      return
    end

    # @edit Sam Cubberly 7/27 - Removed the isbn
    BookPurchase.create!(
      pickupLocation: "Contact seller directly",
      buyer_id: current_user.id,
      seller_id: book.user_id,
      price: book.listing_price,
      book_information_id: book_info.id
    )

    book.destroy
    redirect_to book_purchases_path, notice: "Transaction completed!"
  end

  # @author Anshuman Ranjan 7/25
  # method to search for book listings (home#index search bar)
  # Logic: Search for book in book_INFORMATION table to see if the book was ever uploaded to our site
  #        If we found the book in our library, see if there are any current listings available for sale in book_LISTING table (match with isbn)

  def search
    @query = params[:query].to_s.downcase.strip
    @library_results = BookInformation.where("LOWER(book_informations.title) LIKE :q OR LOWER(book_informations.author) LIKE :q OR LOWER(book_informations.isbn) LIKE :q", q: "%#{@query}%")
    @listing_results = BookListing.where(isbn: @library_results.pluck(:isbn))

    puts "SEARCH RESULTS: Book_Info Items: #{@library_results.count} matched with Book_Listing Items: #{@listing_results} for query: #{@query}"
  end

  # method to search for book listings ("add new listing" search bar)
  # Logic: Search for book in book_INFORMATION table to see if the book was ever uploaded to our site
  #        the if condition is required because the form and search results have been combined into one page (the submit button will add "#query" to URL and use this same view again to show results)
  def find_book
    if params[:query].present?
      @query = params[:query].to_s.downcase.strip
      @library_results = BookInformation.where("LOWER(book_informations.title) LIKE :q OR LOWER(book_informations.author) LIKE :q OR LOWER(book_informations.isbn) LIKE :q", q: "%#{@query}%")
    end
  end

  # end of contributions Anshuman Ranjan

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_book_listing
      @book_listing = BookListing.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def book_listing_params
      params.require(:book_listing).permit(:isbn, :listing_price, :condition, :user_id, :picture, :book_information_id)
    end
end
