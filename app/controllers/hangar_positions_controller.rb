class HangarPositionsController < ApplicationController
  def update
    @hangar_position = HangarPosition.find(params[:id])
    
    if @hangar_position.update(hangar_position_params)
      respond_to do |format|
        format.turbo_stream
        format.json { render json: { status: :ok } }
      end
    else
      respond_to do |format|
        format.turbo_stream { render turbo_stream: turbo_stream.replace("error", partial: "errors") }
        format.json { render json: { errors: @hangar_position.errors }, status: :unprocessable_entity }
      end
    end
  end

  private

  def hangar_position_params
    params.require(:hangar_position).permit(:x, :y, :rotation)
  end
end





