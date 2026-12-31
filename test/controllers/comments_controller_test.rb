require 'test_helper'

class CommentsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @user = create_user('owner')
    @tweet = @user.tweets.create!(text: 'post', image: '')
  end

  test 'requires a login' do
    assert_no_difference('Comment.count') { post tweet_comments_path(@tweet), params: { text: 'hi' } }
    assert_redirected_to new_user_session_path
  end

  test 'saves a comment' do
    sign_in @user
    assert_difference('Comment.count', 1) { post tweet_comments_path(@tweet), params: { text: 'hi' } }
    assert_redirected_to tweet_path(@tweet)
  end

  test 'reports an empty comment' do
    sign_in @user
    assert_no_difference('Comment.count') { post tweet_comments_path(@tweet), params: { text: '' } }
    follow_redirect!
    assert_select 'p.error'
  end
end
