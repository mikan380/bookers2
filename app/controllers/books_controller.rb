class BooksController < ApplicationController
  
  def index
    @book = Book.new    # 新規投稿フォーム（New book）用
    @books = Book.all   # 一覧表示用
  end

  def create
    @book = current_user.books.new(book_params)
    if @book.save
      redirect_to book_path(@book), notice: "You have created book successfully."
    else
      @books = Book.all
      render :index, status: :unprocessable_entity
    end
  end

  def show
    @book = Book.find(params[:id])
    @user = @book.user
    @new_book = Book.new
  end

  def edit
    @book = Book.find(params[:id])
    # 投稿者本人以外は編集画面に入れないようにする場合の制限（任意）
    unless @book.user == current_user
      redirect_to books_path
    end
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
    @book = Book.find(params[:id])
    if @book.destroy
      redirect_to books_path
    else
      render 'show'
    end
  end

  private

  def book_params
    params.require(:book).permit(:title, :body)
  end

end