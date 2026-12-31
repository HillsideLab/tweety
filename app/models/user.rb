class User < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable
  has_many :tweets
  has_many :comments

  # Checked only when the nickname is set, so existing accounts stay usable.
  validates :nickname, presence: true, length: { maximum: 12 },
                       if: -> { new_record? || will_save_change_to_nickname? }
end
