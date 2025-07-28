# Project-6-MasterRubyInsane

# Description (@author Anshuman Ranjan)
Title: Buckeye Book Bazaar  
Description: A web application that allows OSU students to buy and sell used books. 

Getting Started: We utilized Ruby on Rails' built-in local development server for testing/viewing the site. To run a demo of the site:  
- Clone project directory  
- Open terminal and switch current directory to the project directory  
- Ensure you have Ruby + Bundler Installed:
    - rbenv install 3.2.2
    - gem install bundler
    - Install all required gems using:
        - bundle install
- Setup the database:
    - rails db:create
    - rails db:migrate
- **IMPORTANT**: YOU NEED A MASTER KEY to access the project. Add the key below to the corresponding directory:
    - /config/master.key = 8371d36d4bae19004e901cb32dcbd509
    - Contact project owner (Anshuman Ranjan: ranjan.33@osu.edu) for issues regarding the key
- Begin the rails server:
    - rails server
    - In your browser, visit: http://localhost:3000

How to Navigate the site:  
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