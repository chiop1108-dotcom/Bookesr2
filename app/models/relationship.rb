class Relationship < ApplicationRecord

  # フォローする人（follower）はUserモデルのこと
  belongs_to :follower, class_name: "User"

  # フォローされる人（followed）もUserモデルのこと
  belongs_to :followed, class_name: "User"
  
end
