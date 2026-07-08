class BookComment < ApplicationRecord

  belongs_to :user
  belongs_to :book

  # 空のコメントを禁止するバリデーション
  validates :comment, presence: true
  
end
