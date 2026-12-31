require 'test_helper'

class UserTest < ActiveSupport::TestCase
  test 'limits the nickname' do
    user = create_user('alice')
    user.nickname = 'a' * 13
    refute user.valid?
    user.nickname = ''
    refute user.valid?
  end

  test 'keeps an existing long nickname usable' do
    user = create_user('alice')
    user.update_column(:nickname, 'a' * 20)
    assert user.update(email: 'new@example.com')
  end
end
