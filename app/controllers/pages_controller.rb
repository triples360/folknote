class PagesController < ApplicationController
  def index
    @pages = Page.where(user_id: 2)
    @user_name = User.find(2).name
  end

  def new
  end

  def show
    @page = Page.find(params[:id])
  end

  def edit
    @page = Page.find(params[:id])
  end

  def update
    @page = Page.find(params[:id])
    if @page.update(title: params[:title], contents: params[:contents])
      head :ok
    else
      head :unprocessable_entity
    end
  end

end