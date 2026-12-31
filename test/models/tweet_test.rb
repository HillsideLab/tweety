require 'test_helper'

class TweetTest < ActiveSupport::TestCase
  setup { @user = create_user('alice') }

  def tweet(attributes = {})
    @user.tweets.build({ text: 'hello', image: '' }.merge(attributes))
  end

  test 'accepts a web URL or no image' do
    ['', nil, 'http://example.com/a.png', 'https://example.com/a.png?w=1'].each do |url|
      assert tweet(image: url).valid?, url.inspect
    end
  end

  test 'rejects other image values' do
    ['javascript:alert(1)', 'data:text/html,x', '/local.png', 'https://',
     'https://example.com/a.png); position: fixed; (', "https://example.com/#{'a' * 2000}"].each do |url|
      refute tweet(image: url).valid?, url
    end
  end

  test 'requires text of limited length' do
    refute tweet(text: '  ').valid?
    refute tweet(text: 'a' * 1001).valid?
    assert tweet(text: 'a' * 1000).valid?
  end

  test 'limits comments' do
    post = tweet.tap(&:save!)
    refute post.comments.build(user: @user, text: '').valid?
    refute post.comments.build(user: @user, text: 'a' * 501).valid?
    assert post.comments.build(user: @user, text: 'ok').valid?
  end
end
