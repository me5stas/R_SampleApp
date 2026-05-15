module FollowRelationshipsHelper
     def create 
        @user = User.find(params[:followed_id]) 
        current_user.follow(@user) 
        flash[:success] = 'ユーザーをフォローしました' 
        redirect_to request.referer 
    end 

    def destroy 
        @user = FollowRelationship.find(params[:id]).followed 
        current_user.unfollow(@user) 
        flash[:success] = 'ユーザーのフォローを外しました' 
        redirect_to request.referer 
    end 
end
