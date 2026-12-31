class CommentsController < ApplicationController
    before_action :authenticate_user!

    def create
        tweet = Tweet.find(params[:tweet_id])
        comment = tweet.comments.build(text: params[:text], user: current_user)
        flash[:alert] = comment.errors.full_messages.to_sentence unless comment.save
        redirect_to tweet_path(tweet), status: :see_other
    end
end
