class EventsController < ApplicationController
  def create
    # puts "AAAAAAAAAAAHHHHHHHHHH: params[:id_calendar] = #{params[:id_calendar]}"
    # puts "AAAAAAAAAAAAAAAAAAHHHHHHHHHHH: event_params = #{event_params}"
    
    @calendar = Calendar.find(params[:id_calendar])
    @event = @calendar.events.new(event_params)
    
    if @event.save
      # puts "TA WENOOOOOOOOOO"
      render json: @event, status: :created
    else
      # puts "NO SE CREOOOOOOOOOOOOOO!!!!!!!!!!!!!!!!"
      render json: @event.errors, status: :unprocessable_entity
    end
  end

  def event_params
    params.require(:event).permit(:title, :description, :date)
  end

  def all
    @events = Event.all
    render json: @events
  end

  def destroy
    @event = Event.find(params[:id_event])
    @event.destroy
    head :no_content
  end

  def por_calendar
    @calendar = Calendar.find(params[:id_calendar])
    @events = @calendar.events
    render json: @events
  end

  def update
    @event = Event.find(params[:id_event])
    if @event.update(event_params)
      render json: @event
    else
      render json: @event.errors, status: :unprocessable_entity
    end
  end

  def next
    near_date = DateTime.parse(params[:nearDate])
    @event = Event.where(calendar_id: params[:id_calendar])
                .where("date > ?", near_date)
                .order(:date)
                .first
    render json: @event
  end

  def next3
    near_date = DateTime.parse(params[:nearDate])
    @events = Event.joins(calendar: :subscriptions)
                  .where(subscriptions: { user_id: params[:id_user] })
                  .where("date > ?", near_date)
                  .order(:date)
                  .limit(3)
    render json: @events
  end
end