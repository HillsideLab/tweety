ENV["RAILS_ENV"] ||= "test"
require_relative "../config/environment"
require "rails/test_help"

class ActiveSupport::TestCase
  def create_user(nickname)
    User.create!(nickname: nickname, email: "#{nickname}@example.com", password: "password123")
  end
end

class ActionDispatch::IntegrationTest
  include Devise::Test::IntegrationHelpers
end
