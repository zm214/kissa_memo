class CafesController < ApplicationController
  allow_unauthenticated_access only: %i[index show]
  before_action :set_cafe, only: %i[show edit update destroy]
  before_action :authenticate_owner!, only: %i[edit update destroy] 

  def index
    @cafe = Cafe.includes(:user, image_attachment: :blob).order(created_at: :desc)
  end

  def show
    @reviews = @cafe.reviews.includes(:user).order(created_at: :desc)
    @review = Review.new
  end

  def new
    @cafe = Cafe.new
  end

  def create
    @cafe = cafe.new(cafe_params)
    @cafe.user_id = Current.user.id
    if @cafe.save
      redirect_to @cafe, notice: "喫茶店を登録しました。"
    else 
      render :new, status: :unprocessable_entity
    end  
  end

  def edit
  end

  def update
    if @cafe.update(cafe_params)
      redirect_to @cafe, notice: "喫茶店情報を更新しました。"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @cafe.destroy
    redirect_to cafes_path, notice: "喫茶店を削除しました。"
  end

  private

  def set_cafe
    @cafe = Cafe.find(params[:id])
  end

  def authorize_owner!
    return if @cafe.user == Current.user

    redirect_to @cafe, alert: "自分が登録した喫茶店のみ編集・削除できます。"
  end

  def cafe_params
    params.require(:cafe).permit(:name, :address, :business_hours, :signature_menu, :description, :area, :closed_days, :image)
  end
end

