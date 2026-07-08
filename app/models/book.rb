class Book < ApplicationRecord

  # ActiveStorageでimageを持たせる 今回はいらない？
  # has_one_attached :image
  
  # アソシエーション
  belongs_to :user
  # コメント機能
  has_many :book_comments, dependent: :destroy
  # いいね機能
  has_many :favorites, dependent: :destroy

  validates :title, presence: true
  validates :body, presence: true, length: { maximum: 200 }

  def favorited_by?(user)
    favorites.exists?(user_id: user.id)
  end

end
