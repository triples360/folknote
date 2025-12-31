class PagesController < ApplicationController
  def index
  end

  def new
  end

  def show
    @pages = Page.find_all()
  end

end