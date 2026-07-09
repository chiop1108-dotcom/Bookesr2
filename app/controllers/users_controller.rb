class UsersController < ApplicationController
  # 認証をスキップ: サインアップ（new, create）はログイン前に行うため
  allow_unauthenticated_access only: [:new, :create] 
  before_action :is_matching_login_user, only: [:edit, :update]

  def new
    @user = User.new
  end
 
  def create
    @user = User.new(user_params)
    if @user.save
      # ユーザー登録成功後、ログイン画面へリダイレクト
      start_new_session_for @user
      redirect_to user_path(@user), notice: "Welcome! You have signed up successfully."
    else
      # エラー時はフォームを再表示
      render :new, status: :unprocessable_entity
    end
  end

  def index
    @user = Current.user
    @book = Book.new
    @users = User.all # 全てのユーザーデータを取得してビューに渡す
  end

  def show
    @user = User.find(params[:id])
    @books = @user.books # そのユーザーが投稿した本だけを取得
    @book = Book.new # サイドバーの新規投稿フォーム用の空のデータ
    @book_comment = BookComment.new
  end

  def edit
    @user = User.find(params[:id])
  end

  def update
    @user = User.find(params[:id])

    if @user.update(user_params)
      # 成功した場合はユーザーの詳細ページ（またはhome）へリダイレクト
      redirect_to user_path(@user), notice: "You have updated user successfully."
    else
      # 失敗した場合は編集画面を再表示
      render :edit,  status: :unprocessable_entity
    end
  end

  def followings
    user = User.find(params[:id])
    @users = user.followings
  end

  def followers
    user = User.find(params[:id])
    @users = user.followers
  end
  
  private

  def is_matching_login_user
    user = User.find(params[:id])
    unless user.id == Current.user.id
      redirect_to user_path(Current.user)
    end
  end
 
  def user_params
    # name, email_address, password, password_confirmation を許可
    params.require(:user).permit(:name, :email_address, :password, :password_confirmation, :profile_image, :introduction)
  end

end
