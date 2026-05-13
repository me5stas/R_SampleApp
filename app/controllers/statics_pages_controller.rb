class StaticPagesController < ApplicationController
  def home
    if logged_in?
      @tweets = Tweet.includes(:user).all.order(created_at: :desc)
    end
  end
end
