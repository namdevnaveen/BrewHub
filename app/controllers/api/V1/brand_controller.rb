class Api:V1::BrandController < Api::V1::ApplicationController
    def index
        brands = Rails.cache.fetch("brand_list", expires_in: 15.minutes) do
            Brand.order(:name).to_a
        end
        render json: brands
    end 

    def create
        authorize_admin
        brand = Brand.new(brand_params)
    end

    private

    def brand_params
        params.require(:product).permit(:name,:category,:country_of_origin)
    end

end