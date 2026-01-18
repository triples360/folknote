class PagesController < ApplicationController
  def index
    if !user_signed_in?
      redirect_to new_user_session_path
      return
    end
    @pages = Page.where(user_id: current_user.id)
    @user_name = current_user.name
  end

  def new
    @page = Page.create(user_id: current_user.id, title: "New Page", contents: "")
    redirect_to edit_page_path(@page)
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
      redirect_to root_path(@page), notice: 'Page was successfully updated.'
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