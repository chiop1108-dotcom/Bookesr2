class RelationshipsController < ApplicationController
  def create

   Current.user.active_relationships.create(followed_id: params[:user_id])

     # 行う前にいた画面に戻る（元の画面が取得できない場合はルートパスへ）
    redirect_back(fallback_location: root_path)
  end

  def destroy

    relationship = Current.user.active_relationships.find_by(followed_id: params[:user_id])
    relationship.destroy if relationship
    
     # 行う前にいた画面に戻る（元の画面が取得できない場合はルートパスへ）
    redirect_back(fallback_location: root_path)
  end
end
