class CalendarsController < ApplicationController
  def create
    @calendar = Calendar.new(calendar_params)
    if @calendar.save
      render json: @calendar, status: :created
    else
      render json: @calendar.errors, status: :unprocessable_entity
    end
  end

  def show
    @calendar = Calendar.find(params[:id_calendar])
    render json: @calendar
  end

  def calendar_params
    params.require(:calendar).permit(:name, :description)
  end

  def all
    @calendars = Calendar.all
    render json: @calendars
  end

  def destroy
    @calendar = Calendar.find(params[:id_calendar])
    @calendar.destroy
    head :no_content
  end

  def destroy_all
    @calendars = Calendar.all
    @calendars.destroy_all
    head :no_content
  end
end