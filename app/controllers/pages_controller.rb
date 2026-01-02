class PagesController < ApplicationController
  def index
    @pages = Page.where(user_id: 2)
    @user_name = User.find(2).name
  end

  def new
    @page = Page.create(user_id: 2)
  end

  def show
    @page = Page.find(params[:id])
  end

  def edit
    @page = Page.find(params[:id])
  end

  def update
    @page = Page.find_or_create_by(id: params[:id])
    puts "(((())))"
    puts params
    puts "(((())))"
    puts @page.inspect
    puts "(((())))"
    if @page.update(title: params[:title], contents: params[:contents])
      head :ok
    else
      head :unprocessable_entity
    end
  end

  def destroy
    @page = Page.find(params[:id])
    @page.destroy
    redirect_to pages_path
  end

end