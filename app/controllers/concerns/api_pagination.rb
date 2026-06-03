module ApiPagination
  extend ActiveSupport::Concern

  def pagination_params
    if params[:pagination].present?
      params.require(:pagination).permit(:page, :per_page)
    else
      params.permit(:page, :per_page)
    end
  end
end
