class Comment < ApplicationRecord
    MAX_TEXT_LENGTH = 500

    belongs_to :tweet
    belongs_to :user

    validates :text, presence: true, length: { maximum: MAX_TEXT_LENGTH }
end
