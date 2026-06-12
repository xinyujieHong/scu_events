# app/controllers/events_controller.rb
class EventsController < ApplicationController
  before_action :require_login, only: [:new, :create, :edit, :update, :destroy]
  before_action :set_event, only: [:show, :edit, :update, :destroy]
  before_action :require_owner_or_admin, only: [:edit, :update, :destroy]

  def index
    @categories = Category.all
    @events = Event.upcoming
    @events = @events.by_category(params[:category_id])
    @events = @events.by_date(params[:date])
    @events = @events.search(params[:q])
  end

  def show
    @comment = Comment.new
    @comments = @event.comments.includes(:user).order(created_at: :desc)
    @registration = current_user ? Registration.find_by(user: current_user, event: @event) : nil
  end

  def new
    @event = Event.new
    @categories = Category.all
  end

  def create
    @event = Event.new(event_params)
    @event.user = current_user
    if @event.save
      flash[:notice] = "Event created!"
      redirect_to @event
    else
      @categories = Category.all
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    @categories = Category.all
  end

  def update
    if @event.update(event_params)
      flash[:notice] = "Event updated!"
      redirect_to @event
    else
      @categories = Category.all
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @event.destroy
    flash[:notice] = "Event deleted."
    redirect_to events_path
  end

  private

  def set_event
    @event = Event.find(params[:id])
  end

  def require_owner_or_admin
    unless current_user == @event.user || current_user&.admin?
      flash[:alert] = "You can only edit your own events."
      redirect_to @event
    end
  end

  def event_params
    params.require(:event).permit(:title, :description, :location, :start_time, :end_time, :capacity, :category_id)
  end
end
