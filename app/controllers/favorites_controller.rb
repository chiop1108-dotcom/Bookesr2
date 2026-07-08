class FavoritesController < ApplicationController
  def create
    book = Book.find(params[:book_id])
    favorite = Current.user.favorites.new(book_id: book.id)
    favorite.save
    
    # 行う前にいた画面に戻る（元の画面が取得できない場合はルートパスへ）
    redirect_back(fallback_location: root_path)
  end

  def destroy
    book = Book.find(params[:book_id])
    favorite = Current.user.favorites.find_by(book_id: book.id)
    favorite.destroy
    
    # 行う前にいた画面に戻る
    redirect_back(fallback_location: root_path)
  end
end
