require "test_helper"

class AccountTest < ActionDispatch::IntegrationTest
  test "signs up, logs out and logs in again" do
    assert_difference("User.count", 1) do
      post user_registration_path, params: { user: { nickname: "new", email: "new@example.com", password: "password123", password_confirmation: "password123" } }
    end
    delete destroy_user_session_path
    post user_session_path, params: { user: { email: "new@example.com", password: "password123" } }
    follow_redirect!
    assert_select "a[href=?]", "/tweets/new"
  end

  test "shows why a sign up or log in failed" do
    post user_registration_path, params: { user: { nickname: "", email: "bad", password: "1" } }
    assert_select "#error_explanation"
    post user_session_path, params: { user: { email: "none@example.com", password: "wrong-password" } }
    assert_select "p.error"
  end

  # A hash written by Devise 4.8 on the previous version must keep working.
  test "accepts a password hash from the previous version" do
    user = create_user("old")
    user.update_column(:encrypted_password, '$2a$04$PpPwVwerkWHCZHevSYq6Q.OkNXrOEck4l5GuFtpYXyZ4BMW5RfH7q')
    assert user.reload.valid_password?("password123")
  end

  test "renders every page" do
    user = create_user("alice")
    6.times { |i| user.tweets.create!(text: "post #{i}", image: "") }
    tweet = user.tweets.first
    sign_in user
    [root_path, root_path(page: 2), new_tweet_path, tweet_path(tweet), edit_tweet_path(tweet), user_path(user), edit_user_registration_path].each do |path|
      get path
      assert_response :success, path
    end
  end
end
