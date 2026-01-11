# Buckeye Book Bazaar
**Project-6-MasterRubyInsane (Final Project)**
- Contributors: Anshuman Ranjan, Samuel Cubberly, Yunfeng Wang, Oliver Shen
## Description (@author Anshuman Ranjan)
A web application that allows OSU students to buy and sell used books.

# How to Run (Terminal):
- sudo apt update
- sudo apt install -y rbenv build-essential git curl
- sudo apt install -y nodejs npm
- sudo apt install -y libssl-dev zlib1g-dev libreadline-dev libffi-dev libyaml-dev

- mkdir -p ~/.rbenv/plugins
- rm -rf ~/.rbenv/plugins/ruby-build
- git clone https://github.com/rbenv/ruby-build.git ~/.rbenv/plugins/ruby-build

- echo 'export PATH="$HOME/.rbenv/plugins/ruby-build/bin:$PATH"' >> ~/.bashrc
- echo 'eval "$(rbenv init -)"' >> ~/.bashrc
- source ~/.bashrc

- command -v rbenv
- command -v ruby-build
- ruby-build --version

- rbenv install 3.3.3
- rbenv rehash
- ruby -v

**IMPORTANT**: YOU NEED A MASTER KEY to access the project. Add the key below to the corresponding directory:
    - /config/master.key = 8371d36d4bae19004e901cb32dcbd509
    - Contact project owner (Anshuman Ranjan: ranjan.33@osu.edu) for issues regarding the key

- printf "%s" "8371d36d4bae19004e901cb32dcbd509" > config/master.key
- chmod 600 config/master.key

- gem install bundler
- rbenv rehash
- bundle config set --local path vendor/bundle
- bundle install

- bundle exec rails db:create
- bundle exec rails db:migrate
- bundle exec rails server
- In your browser, visit: http://localhost:3000

# How to Navigate the site:  
- Our site requires you to create an account using a "@osu.edu" email address (the email doesn't actually have to exist, so you can use "test@osu.edu")
    - The site will use cookies to generate an ActiveSession (Devise). Disabling cookies will prevent you from logging in/ signing up
    - You will have access to all the buttons/features of the site until you hit logout in the left banner, after which you will need to sign up/sign in again
Limitations:
- The "Forgot Password" system technically works, but we didn't set up the mailer service, so you will not recieve an email with options to reset your password, instead:
    - rails console
    - User.all (find your account's user_id)
    - User.delete {your_user_id}
    - Create a new account
  
# Managers
Overall Project Manager:  Anshuman Ranjan  
Meeting Manager: Oliver Shen  
Other team members: Yunfeng Wang, Sam Cubberly  
  
# Use Cases
- Case 1: CreateAccount/Login
    - Actor: Book Buyer/Seller
    - Stakeholder: Book Buyer/Seller
    - Preconditions: Account Doesn’t Exist/Account Exists
    - Triggers: Route from landing page?
    - Flow:
        - Login: Ask user for username and password
        - Create Account: Ask user for Personal Details + username and password
        - Alternative Flow: Forgot Password, Incorrect Password
- Case 2: Landing Page
    - Actor - Buyers and Sellers / Students
    - Stakeholder - Buyers / sellers
    - Preconditions - Just signed in / created account
    - Triggers - Route from Login page
    - Flow: Has search bar, wishlist, personal book listings, chats
- Case 3: Search Bar
    - Actor - Buyer
    - Stakeholder - Buyer / Seller
    - Preconditions - Someone has an idea for a book title, identifier, or maybe author
    - Triggers - Route from log in / on landing page, or route from book browsing already.
    - Flow - Type book attribute into search bar. Book Browsing will show up.
- Case 4: Book Browsing
    - Actor: Buyers
    - Stakeholder: Buyers / Sellers
    - Preconditions: The book attributes are spelled correctly
    - Triggers: Routed from hitting enter on the search bar
    - Alternative trigger: Someone adds a filter, book browsing reloads
    - Alternative Trigger: Viewing general listings
    - Flow: Hit enter on search bar. Book images, as well as book information, price, seller information shows up in a list.
- Case 5: Filter 
    - Actor - Buyer
    - Stakeholder - Buyer
    - Preconditions - User know what they want to filter on
    - Triggers - On the book browsing page, and click on the filter button.
    - Flow
        - User clicks on filter button.
        - Select a filter or sorting option (below $15, or sort from a-z … )
        - Submit Filter Options
        - Book Browsing loads
- Case 6: Add to Wishlist
    - Actor: Book Buyer
    - Stakeholder: Book Seller
    - Preconditions:Book exist/not exists 
    - Triggers: have book listing browsed
    - Flow
        - Basic Flow: click button, have the book added to buyer’s wishlist
        - Alternative Path: book not exist, create a record to the database (ISBN)
- Case 7: Create Book Listing
    - Actor: Book seller
    - Stakeholder: Book Buyer
    - Preconditions: The user must have an account and be logged in 
    - Triggers: The user clicks the “Create Book Listing” button
    - Flow
    - Basic Flow
        - The user fills out the book listing form
            - ListingID
            - ISBN
            - Listing Price
            - Condition
            - picture of the book
        - The system check for completeness
        - If valid, displayed the listing in the Home page
    - Alternative Path
        - If the ISBN format is invalid or already exists, the system displays an error message.
        - If required fields are missing, the system prompts the user to complete them.


# Meeting Reports
**Meeting 1: 7/15**  
1. Members Present:  
    - Sam Cubberly, Anshuman Ranjan, Oliver Shen, Yunfeng Wang  
2. Goals:   
    - Sam Cubberly: Provide the idea of data tables to enable everyone to clearly understand which data we need and how to categorize them.  
    - Oliver Shen: Supplement the content that we might have missed in user cases.  
    - Yunfeng Wang: Have a clear understanding and ideas about Views to ensure that everyone's tasks are evenly distributed.  
    - Anshuman Ranjan: Share the ideas of use cases to help everyone clearly understand how to write processes correctly.   
3. Meeting Notes:    
    - Five data tables — User Login, Book Information, User Information, Book Purchase, Wishlist.  
    - The four members wrote eight user cases, shared the ideas together.  
    - Nine corresponding views were identified.  
    - Each person was assigned the task of creating the tables are generating default 7 RAILS routes for sprint 1.  
  
**Meeting 2: 7/20 Stand Up**  
1. Members Present:    
    - Sam Cubberly, Anshuman Ranjan, Oliver Shen, Yunfeng Wang  
2. Goals:  
    - We wanted to see how everyone implemented the code, and then make plans to change code.  
3. Meeting Notes:  
    - Currently, the website has multiple basic views, providing access to modify the overall model of the website.  
    - Everyone has achieved this goal and, in the process, has also paved the way for faster development (using the framework).  
    - The website does work very well. It just needs to be connected together and refined with a clear layout.  
  
**Meeting 3: 7/20**  
1. Members Present:    
    - Sam Cubberly, Anshuman Ranjan, Oliver Shen, Yunfeng Wang  
2. Goals:    
    - Sam Cubberly: Goals to share thoughts on all page functions and logic, especially the wishlist page.  
    - Oliver Shen: Goals to list all the view pages and everyone can pick one or two to deal with.  
    - Yunfeng Wang: Goals to share the content related to User Infomation and discuss whether a dedicated page is needed for it.  
    - Anshuman Ranjan: Provide the logic of layout and landing page to make everyone clear about what should be included in the layout.  
3. Meeting Notes:  
    - Based on the views we discussed for the first time, we updated and expanded the important pages.  
    - We have currently designed Landing Page, layout.erb, my profile page, book listing page and my wishlist page. transaction history page and add new listing page.  
    - We ensured that everyone understood the logic, layout and interrelationships of each page.  
    - Each member was assigned 1 to 2 pages as tasks for sprint2.  

**Meeting 4: 7/27**  
1. Members Present:    
    - Sam Cubberly, Anshuman Ranjan, Oliver Shen, Yunfeng Wang  
2. Goals:    
    - Sam Cubberly: Make sure the book_information_id works good in book_listing table
    - Oliver Shen: Show how add new listing and transaction history page works
    - Yunfeng Wang: To clear the logic of add new listing and add new book
    - Anshuman Ranjan: Share the idea of searching and discuss why it not work.
3. Meeting Notes:  
    - Everyone understand the logic of searching in main page
        - Search method in book_listings (Filter by Title or author
Then update the display)
    - Clearly the way to create Book Listing
        - Call a get request to search book_information for an ID that matches ISBN
        - If ID returns, set in book_information_id in book_listings
        - If no ID returns, have them put in new information
        Whatever this ID is, set that to book_information_id
    Make sure any neccessary button are showed in side bar.

# Contributions
Anshuman Ranjan:
(07/19/25)
- "rails new ."  
- "bundle install gem 'devise'" -> "rails generate devise:install"  
- "rails generate controller home index" -> routes.rb: "root to: "home#index"  
- "rails generate devise User"  
- "rails generate migration AddCustomFieldsToUsers first_name:string last_name:string osu_id:string phone:string address:string"  
- "rails generate migration RemoveOsuEmailFromUsers osu_email:string"  
- "rails generate devise:views"  
- "rails generate controller users index"  
- Ruby code in app/views/users/index.html.erb

(07/25/25)
- route.rb: added users#show route to show current user details (My Account button) + set landing page to home#index
- user_controller.rb: added show method that checks for valid user_id (security) before getting the table entry for current user
- users/show.html.erb: Displays the user table contents for the current user (view)

- application_controller.rb: added requirement for user to be authenticated before using site

 - book_listing/search.html.erb: created view that displays search results for book listing by isbn, title, and author
- book_listings_controller.rb: created method that finds book listings based on isbn, title, and author (uses both book information and book listing tables)

- modified devise/views/edit.html.rb to properly update all fields in the user model

- index.html.erb: created the app logo (png) and formatted a minimalistic search/homepage
- views/layouts/application.html.erb: created the layout.erb file for all the pages on the site (top banner and side banner)

(07/27/25)
- book_listing/find_book.html.erb: created view that provides search bar + results for books in book information so that user can create a new listing for that book.  
        if the book is not found in listing, gives user the option to add the book to the database/library so they can create a listing for it (book information has_many book_listing)
- book_listing/search.html.erb updated to follow the same bootstrap design conventions as the rest of the team
- Created instructions on how to setup/test application in readme.md: Description
    
Yunfeng Wang:
- Designed and implemented the Book Information module
- Developed the full controller (book_information_controller.rb) with index, new, create, edit, update, and show actions
- Created views including new_information.html.erb, index.html.erb, and others to allow viewing and managing system-wide book metadata (ISBN, title, author, etc.)
- Reworked internal routing logic to avoid collision with Book Listing and preserve system modularity.
- Integrated system-wide book metadata with user-facing features, linked Book Information entries with wishlist buttons
- Separated general book information from actual listings to ensure cleaner user experience
- Diagnosed and fixed Missing template errors by customizing render paths in controller to accommodate renamed view files
- Maintained book_information_index_path clarity in the sidebar navigation
- Modified left sidebar (layouts/application.html.erb), added new navigation item: “Book Information” (later renamed to “Book Information Dierctory” for clarity)
- Implemented presence validation for key fields, like presence of ISBN, title, and author in the BookInformation model - Displayed validation errors in the form, with proper status code (:unprocessable_entity)

Oliver Shen:  
Designed and Implemented the MVC Architecture for Book Listing
* Created the BookListing model with fields: isbn, listing_price, condition, picture, and user_id
* Added validations, including image format and size restrictions, as well as regex-based ISBN format checking (supports 10- or 13-digit formats, hyphens allowed)
* Used ActiveStorage to enable image uploads and display
* Built the full book_listings_controller.rb with standard CRUD actions: create, show, edit, update, destroy
* Implemented the complete_transaction method: when a buyer clicks “Buy it!”, the system records the transaction into the BookPurchase table and deletes the original listing
* Improved related views:
    * index.html.erb: listing page with Bootstrap layout
    * _form.html.erb: reusable form for new/edit, including image upload
    * show.html.erb: detailed listing view with conditional buttons for buyer/seller
    * new.html.erb, edit.html.erb: form views for creating/editing listings

Built Transaction History Feature Using BookPurchase
* Developed book_purchases_controller.rb#index to display the current user’s transaction history (both purchases and sales)
* Styled index.html.erb to show seller, buyer, price, and date of transaction
* Inserted transaction logic into book_listings_controller.rb#complete_transaction to:
    * Create a new BookPurchase
    * Redirect to history view
    * Remove the original BookListing

Integrated BookListing with BookInformation
* Note: Some of this integration was later simplified or skipped to decouple BookListing from BookInformation for flexibility.
* In book_listings_controller.rb#create: added logic to check whether a book with the given ISBN exists in BookInformation. If not, redirect to new_book_information_path to prompt the user to add book metadata
* In book_information_controller.rb#create: used passed parameters to redirect back to the listing’s show page after adding the missing book
* In index.html.erb, used ISBN as a key to display associated book metadata such as title and author from the BookInformation table

- Sam Cubberly
	- Models / DB
		- Created book_purchases table
			- book_purchase model
				- used foreign_key to establish two foreign keys to user
				- used validations to determine non-null and length
		- Created wishlists table
			- wishlist model
				- validates for constraints
				- used uniqueness: { scope: ... } to make sure that for each user, book_information is unique	
		- Book_information model
			- Created the has_many relationships ith book_purchases, wishlists, and book_listings
		- User Model
			- received the foreign_key in book_purchase, using has_many nd inverse_of
	- Controllers
		- Book_listings
			- Changed index method to allow for filtered book_listigns by book_id, using params from a get request
		- Book_purchases controller
			- created the new, show, create, destroy methods
			- checked params using require and permit	
			- used .include? to check for params, and used BookListing.where  check for a condition
			- condition was matching the book_information_id
		- Wishlists controller
			- created new, index, user, show, create, destroy
			- checked params using require and permit
			- filtered user to show only the current user's wishlist
	- Views
		- Book_information
			- index: added buttons using link_to
				- sent parameters in the new_wishlist_path and book_listings_path
				- used bootstrap for the btn-primary styling of buttons
		- Book Listing
			- find_book: sent the book_information_id param to the new book listing form
				- this is so that it can be connected to the book_information table
			- form.html.erb
				- used style= "display: none;" to hide the first two parts of the form
				- used value in the form.number_field to set a default value into the form
					- because of none display, it can't be changed by the user before submission
			- Index
				- added a button to wishlist, passing the proper parameters and bootstrap
		- Book Purchases
			- destroy
			- new.html.erb
				- used the form_with model to create a form
				- form.submit, form.label, form.text/number_field
			- show.html.erb: Just listed buyer and seller and pickuplocation
		- Layouts
			- application.html.erb
				- edited to make sure that the correct wishlist path was called
		- wishlists
			- destroy.html.erb
			- index and user html
				- used link_to to send a get request to book_information and book_listings
				- used logic on slides to delete an entry in the wishlist
					- form sends get request for wishlist id, then sends a delete request		
			- new
				- used form_with model
				- hid the user so that I can call the current_user.id in devise
				- Submitting the form using form.submit
	- Routes
		- used resource to produce all of the usual controller method routes
		- used only to then reduce that to strictly the ones I used
		- used get "wishlist_user", to "wishlists#user" to then ensure that you can access the user index



# Sprint #1
Due 7/17/25  
Create the tables are generate default 7 RAILS routes  
User Login + User Information- Anshuman Ranjan  
Book Information               - Yunfeng Wang  
Book Purchase + Wishlist   - Sam Cubberly  
Book Listing		          - Oliver Shen
   
# Sprint #2
Due 7/22/25  
Landing Page, Add new Listing page - Yunfeng Wang  
Layout.erb, My Profile Page - Anshuman Ranjan  
Book Listing Page, Transaction History Page - Oliver Shen  
My Wishlist Page, Wishlish button in Book Listing Page - Sam Cubberly  

# Sprint #3
Due 7/27/25  
- Search
    - Search method in book_listings ⇒ Anshuman Ranjan
    - Copy Logic ADD FOR WISHLIST ⇒  Sam Cubberly
- Book_information ⇒ Will
    - Create a link to the Books page 
- Book_purchase => Oliver
    - Create a link for the book purchases / transaction history

# Sprint #4
Due 7/27/25 11:59 pm  
- This is for the final submission  
    - Everyone need to update the contributions in README.md  
    - Remove the files and codes which aren’t being used anymore  
    - Make sure the web works good without any bugs.  
