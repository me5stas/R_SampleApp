class StaticPagesController < ApplicationController
  def home 
    if logged_in? 
      @tweets = Tweet.all.order(created_at: "DESC") 
      @new_tweet = current_user.tweets.new 
    end

    following_ids = "SELECT followed_id FROM follow_relationships WHERE follower_id = :user_id"
      @tweets=Tweet.where("user_id IN (#{following_ids}) OR user_id = :user_id", user_id: current_user.id).order(created_at: "DESC")
    end
  end
  
  reply_ids = "SELECT reply_tweet_id FROM reply_relationships" 
  @tweets=Tweet.where("user_id IN (#{following_ids}) OR user_id = :user_id", user_id: current_user.id).where.not("id IN (#{reply_ids})").order(created_at: "DESC") 

end
