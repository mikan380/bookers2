class Book < ApplicationRecord
  belongs_to :user

  # ▼ ここにバリデーションを追加します
  validates :title, presence: true
  validates :body, presence: true, length: { maximum: 200 }
end