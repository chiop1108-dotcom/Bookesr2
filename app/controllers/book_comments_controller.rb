class BookCommentsController < ApplicationController
  def create
    book = Book.find(params[:book_id])
    comment = Current.user.book_comments.new(book_comment_params)
    comment.book_id = book.id
    comment.save
    
    # 行う前にいた画面に戻る（元の画面が取得できない場合はルートパスへ）
    redirect_back(fallback_location: root_path)
  end

  def destroy
    comment = Current.user.book_comments.find_by(id: params[:id])

    if comment
    comment.destroy
    end

    # 行う前にいた画面に戻る
    redirect_back(fallback_location: root_path)
  end

  private

  def book_comment_params
    params.require(:book_comment).permit(:comment)
  end
end
