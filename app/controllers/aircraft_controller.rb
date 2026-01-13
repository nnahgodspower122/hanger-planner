class AircraftController < ApplicationController
  before_action :set_aircraft, only: [:show, :edit, :update, :destroy]

  def index
    @aircraft = Aircraft.includes(:aircraft_type, hangar_position: :hangar).all
  end

  def show
  end

  def new
    @aircraft = Aircraft.new
    @aircraft_types = AircraftType.all
  end

  def create
    @aircraft = Aircraft.new(aircraft_params)

    if @aircraft.save
      redirect_to aircraft_index_path, notice: "Aircraft was successfully created."
    else
      @aircraft_types = AircraftType.all
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    @aircraft_types = AircraftType.all
  end

  def update
    if @aircraft.update(aircraft_params)
      redirect_to aircraft_index_path, notice: "Aircraft was successfully updated."
    else
      @aircraft_types = AircraftType.all
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @aircraft.destroy
    redirect_to aircraft_index_path, notice: "Aircraft was successfully deleted."
  end

  private

  def set_aircraft
    @aircraft = Aircraft.find(params[:id])
  end

  def aircraft_params
    params.require(:aircraft).permit(:tail_number, :aircraft_type_id, :status)
  end
end
