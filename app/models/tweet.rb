class Tweet < ApplicationRecord
    MAX_TEXT_LENGTH = 1000
    MAX_IMAGE_LENGTH = 2000

    belongs_to :user
    has_many :comments, dependent: :destroy

    validates :text, presence: true, length: { maximum: MAX_TEXT_LENGTH }
    validates :image, length: { maximum: MAX_IMAGE_LENGTH }
    validate :image_must_be_web_url

    def self.web_url?(value)
        uri = URI.parse(value.to_s)
        uri.is_a?(URI::HTTP) && uri.host.present?
    rescue URI::Error
        false
    end

    private

    def image_must_be_web_url
        return if image.blank? || self.class.web_url?(image)
        errors.add(:image, 'must be an http or https URL')
    end
end
