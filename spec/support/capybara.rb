RSpec.configure do |config|
  config.before(:each, type: :system) do
    url = ENV.fetch("SELENIUM_CHROME_URL", nil)
    Capybara.enable_aria_label = true

    if url
      Capybara.server_host = "0.0.0.0"
      Capybara.app_host = "http://#{IPSocket.getaddress(Socket.gethostname)}"
      driven_by :selenium, using: :headless_chrome, options: { browser: :remote, url: url }
    else
      driven_by :selenium, using: :headless_chrome do |options|
        chrome_path = ENV.fetch("CHROME_PATH", nil)
        if chrome_path
          options.binary = chrome_path
          options.add_argument("--no-sandbox")
        end
      end
    end
  end
end
