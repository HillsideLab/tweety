require 'test_helper'

class HardeningTest < ActionDispatch::IntegrationTest
  test 'does not expose unused framework routes' do
    paths = Rails.application.routes.routes.map { |r| r.path.spec.to_s }
    assert_empty paths.grep(/active_storage|cable/)
  end

  test 'hardens production settings' do
    source = Rails.root.join('config/environments/production.rb').read
    assert_match(/^\s*config\.force_ssl = true$/, source)
    assert_match(/^\s*config\.log_level = :info$/, source)
  end
end
