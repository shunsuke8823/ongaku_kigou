RSpec.configure do |config|
  config.before(:each, type: :system) do
    url = ENV.fetch("SELENIUM_CHROME_URL", nil)

    if url
      Capybara.server_host = "0.0.0.0"
      Capybara.app_host = "http://#{IPSocket.getaddress(Socket.gethostname)}"
      driven_by :selenium, using: :headless_chrome, options: { browser: :remote, url: url }
    else
      driven_by :selenium, using: :headless_chrome
    end
  end
end
