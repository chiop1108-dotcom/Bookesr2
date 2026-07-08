class BooksController < ApplicationController
    before_action :is_matching_login_user, only: [:edit, :update, :destroy]

  def new
    @book = Book.new
  end

  def create
    # １.&2. データを受け取り新規登録するためのインスタンス作成
    @book = Book.new(book_params)
    @book.user_id=Current.user.id
    # 3. データをデータベースに保存するためのsaveメソッド実行
    if @book.save
    # 4. booksのshow画面へリダイレクト
       redirect_to book_path(@book),notice:"You have created book successfully."
    else
      @books = Book.all
      @user = Current.user
      render :index, status: :unprocessable_entity
    end

  end

  def index
    @book = Book.new
    @books = Book.all
    @user = Current.user
  end

  def show
    @book_detail = Book.find(params[:id]) # 詳細表示したい本（※名前の重複を避けるため別名に）
    @user = @book_detail.user             # その本を投稿したユーザーを特定
    @books = @user.books                  # そのユーザーの本一覧を取得
    @book = Book.new
    @book_comment = BookComment.new
  end

  def edit
  # ログインしているユーザーの所有する本の中から探す
  @book = Current.user.books.find(params[:id])
  end

  def update
    @book = Book.find(params[:id])
    if @book.update(book_params)
      redirect_to book_path(@book), notice: "You have updated book successfully."
    else
      render :edit, status: :unprocessable_entity
    end    
  end

  def destroy
    book = Book.find(params[:id])
    book.destroy
    redirect_to books_path
  end

  private

  def is_matching_login_user
    book = Book.find(params[:id])
    unless book.user.id == Current.user.id
      redirect_to books_path
    end
  end

  # ストロングパラメータ
  def book_params
    params.require(:book).permit(:title, :body)
  end
end
