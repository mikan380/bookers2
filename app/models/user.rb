class User < ApplicationRecord
  has_secure_password
  has_many :sessions, dependent: :destroy
  has_many :books, dependent: :destroy

  has_one_attached :profile_image # ← これを追加

  # ★ 名前が空のまま登録されないようにするバリデーションを追加
  validates :name, presence: true, length:{ minimum: 2, maximum: 20 }, uniqueness: true
  validates :introduction, length:{ maximum: 50 }
  normalizes :email_address, with: ->(e) { e.strip.downcase }
end
