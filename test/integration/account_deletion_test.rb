require 'test_helper'

class AccountDeletionTest < ActionDispatch::IntegrationTest
  test 'removes the posts and comments of a deleted account' do
    leaver = create_user('leaver')
    stayer = create_user('stayer')
    own_post = leaver.tweets.create!(text: 'by leaver', image: '')
    own_post.comments.create!(user: stayer, text: 'reply')
    other_post = stayer.tweets.create!(text: 'by stayer', image: '')
    other_post.comments.create!(user: leaver, text: 'from leaver')

    sign_in leaver
    delete user_registration_path

    assert_equal [other_post], Tweet.all.to_a
    assert_equal 0, Comment.count
    get root_path
    assert_response :success
    get tweet_path(other_post)
    assert_response :success
  end
end
