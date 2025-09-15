# login_test.rb
require 'selenium-webdriver'
require 'watir'

puts "🚀 Starting SauceDemo login test..."

# Create a new Chrome browser instance
browser = Watir::Browser.new :chrome

begin
  # Step 1: Navigate to the website
  puts "📱 Navigating to SauceDemo website..."
  browser.goto 'https://www.saucedemo.com/'
  sleep 2
  
  # Show current page info
  puts "📄 Page title: #{browser.title}"
  puts "🔗 Current URL: #{browser.url}"
  
  # Step 2: Fill in username
  puts "👤 Entering username (standard_user)..."
  username_field = browser.text_field(id: 'user-name')
  username_field.set 'standard_user'
  sleep 2
  
  # Step 3: Fill in password  
  puts "🔐 Entering password..."
  password_field = browser.text_field(id: 'password')
  password_field.set 'secret_sauce'
  sleep 2
  
  # Step 4: Click login button
  puts "🖱️ Clicking login button..."
  login_button = browser.button(id: 'login-button')
  login_button.click
  sleep 2
  
  # Step 5: Check if login was successful
  puts "🔍 Checking login result..."
  
  if browser.url.include?('inventory.html')
    puts "✅ SUCCESS! Login worked perfectly!"
    puts "🏪 Now on products page: #{browser.url}"
    
    # Count products on the page
    products = browser.divs(class: 'inventory_item')
    puts "📦 Found #{products.count} products available"
    
    # Show first 3 product names
    puts "🛍️ First few products:"
    products.take(3).each_with_index do |product, index|
      product_name = product.div(class: 'inventory_item_name').text
      puts "   #{index + 1}. #{product_name}"
    end
    
    # Step 6: Add specific item to cart (Sauce Labs Bolt T-Shirt)
    puts "🛒 Adding Sauce Labs Bolt T-Shirt to cart..."
    add_to_cart_btn = browser.element(xpath: '//*[@id="add-to-cart-sauce-labs-bolt-t-shirt"]')
    add_to_cart_btn.click
    sleep 2
    
    # Step 7: Open cart
    puts "🛍️ Opening cart..."
    cart_icon = browser.element(xpath: '//*[@id="shopping_cart_container"]/a')
    cart_icon.click
    sleep 2
    
    # Step 8: Checkout
    puts "💳 Clicking checkout..."
    checkout_btn = browser.element(xpath: '//*[@id="checkout"]')
    checkout_btn.click
    sleep 2
    
    puts "✅ Reached checkout page!"
    
  else
    puts "❌ FAILED! Login didn't work"
    puts "🔗 Still on: #{browser.url}"
    
    # Check for error messages
    error_container = browser.div(class: 'error-message-container')
    if error_container.present?
      error_text = error_container.text
      puts "⚠️ Error message: #{error_text}"
    end
  end
  
  puts "\n⏰ Waiting 5 seconds so you can see the results..."
  sleep 5
  
rescue StandardError => e
  puts "💥 Something went wrong: #{e.message}"
  puts "🔧 Make sure Chrome browser is installed!"
  sleep 5
ensure
  # Always close browser, even if something goes wrong
  puts "🚪 Closing browser..."
  browser.close if browser
  puts "🎉 Test completed!"
end
