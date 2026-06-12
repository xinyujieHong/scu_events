# app/controllers/comments_controller.rb
class CommentsController < ApplicationController
  before_action :require_login
  before_action :set_event

  def create
    @comment = @event.comments.build(comment_params)
    @comment.user = current_user
    if @comment.save
      flash[:notice] = "Comment posted!"
    else
      flash[:alert] = @comment.errors.full_messages.to_sentence
    end
    redirect_to @event
  end

  def destroy
    @comment = Comment.find(params[:id])
    if @comment.user == current_user || current_user.admin?
      @comment.destroy
      flash[:notice] = "Comment deleted."
    else
      flash[:alert] = "You can only delete your own comments."
    end
    redirect_to @event
  end

  private

  def set_event
    @event = Event.find(params[:event_id])
  end

  def comment_params
    params.require(:comment).permit(:body)
  end
end
