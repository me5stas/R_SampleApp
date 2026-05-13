class StaticPagesController < ApplicationController
  def home
    if logged_in?
      @tweets = Tweet.all.order(controller.rb)
      @new_tweet = current_user.tweets.new
  end
end
