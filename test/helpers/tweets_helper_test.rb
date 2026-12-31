require 'test_helper'

class TweetsHelperTest < ActionView::TestCase
  test 'quotes the URL' do
    assert_equal 'background-image: url("https://example.com/a.png");',
                 tweet_background_style('https://example.com/a.png')
  end

  test 'returns nothing for a value that is not a web URL' do
    assert_nil tweet_background_style('x); position: fixed')
    assert_nil tweet_background_style(nil)
  end
end
