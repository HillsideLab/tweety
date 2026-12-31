class TweetsController < ApplicationController
    before_action :move_to_index, except: [:index, :show]
    before_action :set_own_tweet, only: [:edit, :update, :destroy]

    def index
        @tweets = Tweet.includes(:user).order("created_at DESC").page(params[:page]).per(5)
    end

    def new
        @tweet = Tweet.new
    end

    def create
        @tweet = current_user.tweets.build(tweet_params)
        render :new, status: :unprocessable_content unless @tweet.save
    end

    def destroy
        @tweet.destroy
    end

    def edit
    end

    def update
        render :edit, status: :unprocessable_content unless @tweet.update(tweet_params)
    end

    def show
        @tweet = Tweet.find(params[:id])
        @comments = @tweet.comments.includes(:user)
    end

    private

    def tweet_params
        params.permit(:image, :text)
    end

    def move_to_index
        redirect_to action: :index unless user_signed_in?
    end

    def set_own_tweet
        @tweet = Tweet.find(params[:id])
        redirect_to root_path unless @tweet.user_id == current_user.id
    end
end
