class ReviewsController < ApplicationController
  before_action :set_cafe
  before_action :set_review, only: :destroy
  before_action :authorize_owner!, only: :destroy

  def create
    @review = @cafe.reviewsbuild(review_params)
    @review.user = Current.user

    if @review.save
      redirect_to @cafe, notice: "レビューを投稿しました"
    else
      @reviews = @cafe.reviews.includes(:user),order(create_at: :desc)
      render "cafe/show", status: :unprocessable_entity
    end
  end

  def destroy
    @review.destroy
    redirect_to @cafe, notice: "レビューを削除しました。"
  end

  private

  def set_cafe
    @cafe = Cafe.find(params[:cafe_id])
  end

  def set_review
    @review = @cafe.reviews.find(params[:id])
  end

  def authorize_owner!
    return if @review.user == Current.user
    redirect_to @cafe, alert: "自分が投稿したレビューのみ削除ができます。"
  end
  
  def review_params
    params.require(:review).permit(:rating, :body)
  end
  
end
