class Book < ApplicationRecord

  # ActiveStorageでimageを持たせる 今回はいらない？
  # has_one_attached :image
  
  # アソシエーション（userと）
  belongs_to :user

  validates :title, presence: true
  validates :body, presence: true, length: { maximum: 200 }

end
