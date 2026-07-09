class User < ApplicationRecord
  has_secure_password

  validates :password, presence: true, length: { minimum: 6 }, allow_nil: true
  validates :name, uniqueness: true, length: { in: 2..20 }
  validates :introduction, length: { maximum: 50 }


  has_many :sessions, dependent: :destroy
  has_many :books, dependent: :destroy
  # コメント機能
  has_many :book_comments, dependent: :destroy
  # いいね機能
  has_many :favorites, dependent: :destroy
  #フォローする側
  has_many :active_relationships, class_name: "Relationship", foreign_key: "follower_id", dependent: :destroy
  #フォローされる側
  has_many :followings, through: :active_relationships, source: :followed
  has_many :passive_relationships, class_name: "Relationship", foreign_key: "followed_id", dependent: :destroy
  #フォロワー一覧取得
  has_many :followers, through: :passive_relationships, source: :follower


  # ActiveStorageでimageを持たせる ？
  has_one_attached :profile_image

 def get_profile_image(width, height)
    if profile_image.attached?
      profile_image.variant(resize_to_limit: [width, height]).processed
    else
      'no_image.jpg' # app/assets/images/no_image.jpg を表示
    end
  end

  # 自分が相手をフォローしているか判定するメソッド
  def following?(other_user)
    self.followings.include?(other_user)
  end




  normalizes :email_address, with: ->(e) { e.strip.downcase }


end
