class FeedbacksController < ApplicationController
  before_action :require_admin, only: [:index]

  def index
    @feedbacks = Feedback.order(created_at: :desc)
  end

  def new
    @feedback = Feedback.new
  end

  def create
    @feedback = Feedback.new(feedback_params)
    if @feedback.save
      redirect_to root_path, notice: "Повідомлення надіслано! Ми зв'яжемося з вами."
    else
      render :new, status: :unprocessable_entity
    end
  end

  private

  def feedback_params
    params.require(:feedback).permit(:name, :email, :message)
  end
end