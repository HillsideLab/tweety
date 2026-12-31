require 'test_helper'

class TweetsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @owner = create_user('owner')
    @other = create_user('other')
    @tweet = @owner.tweets.create!(text: 'original', image: 'https://example.com/a.png')
  end

  test 'shows posts to anyone' do
    get root_path
    assert_response :success
    get tweet_path(@tweet)
    assert_response :success
    assert_select 'div.content_post[style=?]', 'background-image: url("https://example.com/a.png");'
  end

  test 'does not style a post with a stored unsafe value' do
    @tweet.update_column(:image, 'x); position: fixed; (')
    get tweet_path(@tweet)
    assert_response :success
    refute_includes response.body, 'position: fixed'
  end

  test 'creates a valid post only' do
    sign_in @owner
    assert_difference('Tweet.count', 1) { post tweets_path, params: { text: 'new', image: '' } }
    assert_no_difference('Tweet.count') { post tweets_path, params: { text: 'new', image: 'bad' } }
    assert_select 'p.error'
  end

  test 'lets the owner edit, update and delete' do
    sign_in @owner
    get edit_tweet_path(@tweet)
    assert_response :success
    patch tweet_path(@tweet), params: { text: 'changed' }
    assert_equal 'changed', @tweet.reload.text
    assert_difference('Tweet.count', -1) { delete tweet_path(@tweet) }
  end

  test 'keeps other users out' do
    sign_in @other
    get edit_tweet_path(@tweet)
    assert_redirected_to root_path
    patch tweet_path(@tweet), params: { text: 'changed' }
    assert_redirected_to root_path
    assert_no_difference('Tweet.count') { delete tweet_path(@tweet) }
    assert_equal 'original', @tweet.reload.text
  end
end
