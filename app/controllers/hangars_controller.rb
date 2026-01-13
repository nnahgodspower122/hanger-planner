class HangarsController < ApplicationController
  def index
    @hangars = Hangar.all
  end

  def show
    @hangar = Hangar.find_by(id: params[:id]) || Hangar.first
    @hangar_positions = @hangar&.hangar_positions&.includes(:aircraft => :aircraft_type) || []
    @viewer_mode = params[:mode] == "viewer"
  end

  def export
    @hangar = Hangar.find(params[:id])
    @hangar_positions = @hangar.hangar_positions.includes(:aircraft => :aircraft_type)

    respond_to do |format|
      format.svg do
        render inline: render_to_string(partial: "hangars/export_svg", locals: { hangar: @hangar, hangar_positions: @hangar_positions }),
               content_type: "image/svg+xml",
               disposition: "attachment; filename=hangar_#{@hangar.id}_#{Date.today}.svg"
      end
      format.png do
        
        redirect_to export_hangar_path(@hangar, format: :svg), notice: "PNG export requires additional setup. Exporting as SVG instead."
      end
    end
  end
end



