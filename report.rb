# login_test.rb
require 'selenium-webdriver'
require 'watir'
require 'fileutils'

puts "🚀 Starting SauceDemo login test..."

# Buat folder evidence
evidence_dir = "evidence"
FileUtils.mkdir_p(evidence_dir)

# File report HTML
report_file = "report.html"

# Buka file HTML untuk tulis log
File.open(report_file, "w") do |f|
  f.puts "<html><head><title>SauceDemo Test Report</title>"
  f.puts "<style>
    body { font-family: Arial, sans-serif; margin: 20px; background: #f8f8f8; }
    h1 { color: #333; }
    .step { border: 1px solid #ddd; border-radius: 10px; background: #fff; padding: 15px; margin-bottom: 20px; }
    .step h2 { margin: 0 0 10px 0; color: #444; }
    img { max-width: 500px; border: 1px solid #ccc; border-radius: 5px; }
  </style></head><body>"
  f.puts "<h1>🧪 SauceDemo Automation Report</h1>"
end

# Fungsi untuk screenshot + log ke HTML
def log_step(browser, evidence_dir, report_file, step_name, message)
  file_path = File.join(evidence_dir, "#{step_name}.png")
  browser.screenshot.save(file_path)
  puts "📸 Evidence saved: #{file_path}"

  File.open(report_file, "a") do |f|
    f.puts "<div class='step'>"
    f.puts "<h2>#{message}</h2>"
    f.puts "<img src='#{file_path}' alt='#{step_name}'>"
    f.puts "</div>"
  end
end

# Create a new Chrome browser instance
browser = Watir::Browser.new :chrome

begin
  puts "📱 Navigating to SauceDemo website..."
  browser.goto 'https://www.saucedemo.com/'
  sleep 2
  log_step(browser, evidence_dir, report_file, "01_login_page", "Login Page Loaded")

  puts "👤 Entering username..."
  browser.text_field(id: 'user-name').set 'standard_user'
  sleep 2

  puts "🔐 Entering password..."
  browser.text_field(id: 'password').set 'secret_sauce'
  sleep 2
  log_step(browser, evidence_dir, report_file, "02_credentials_filled", "Credentials Filled")

  puts "🖱️ Clicking login button..."
  browser.button(id: 'login-button').click
  sleep 2
  log_step(browser, evidence_dir, report_file, "03_logged_in", "Logged In Successfully")

  if browser.url.include?('inventory.html')
    puts "✅ SUCCESS! Login worked."

    puts "🛒 Adding Sauce Labs Bolt T-Shirt to cart..."
    browser.element(xpath: '//*[@id="add-to-cart-sauce-labs-bolt-t-shirt"]').click
    sleep 2
    log_step(browser, evidence_dir, report_file, "04_item_added", "Item Added to Cart")

    puts "🛍️ Opening cart..."
    browser.element(xpath: '//*[@id="shopping_cart_container"]/a').click
    sleep 2
    log_step(browser, evidence_dir, report_file, "05_cart_page", "Cart Page Opened")

    puts "💳 Clicking checkout..."
    browser.element(xpath: '//*[@id="checkout"]').click
    sleep 2
    log_step(browser, evidence_dir, report_file, "06_checkout_page", "Checkout Page Opened")

  else
    puts "❌ FAILED! Login didn't work"
    log_step(browser, evidence_dir, report_file, "error_login_failed", "Login Failed")
  end

rescue StandardError => e
  puts "💥 Something went wrong: #{e.message}"
  log_step(browser, evidence_dir, report_file, "error_exception", "Exception Occurred: #{e.message}")
ensure
  puts "🚪 Closing browser..."
  browser.close if browser
  File.open(report_file, "a") do |f|
    f.puts "</body></html>"
  end
  puts "🎉 Test completed! Report generated at: #{report_file}"
end
