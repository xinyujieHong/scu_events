# app/controllers/registrations_controller.rb
class RegistrationsController < ApplicationController
  before_action :require_login

  def create
    @event = Event.find(params[:event_id])
    @registration = Registration.new(user: current_user, event: @event)
    if @registration.save
      flash[:notice] = "You're registered for #{@event.title}!"
    else
      flash[:alert] = @registration.errors.full_messages.to_sentence
    end
    redirect_to @event
  end

  def destroy
    @event = Event.find(params[:event_id])
    @registration = Registration.find_by(user: current_user, event: @event)
    if @registration
      @registration.destroy
      flash[:notice] = "Registration cancelled."
    else
      flash[:alert] = "You weren't registered for this event."
    end
    redirect_to @event
  end
end
