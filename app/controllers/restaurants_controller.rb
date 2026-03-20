class RestaurantsController < ApplicationController
    before_action :set_restaurant, only: [:show, :update, :destroy]
  
    # GET /restaurants
    def index
        restaurants = Restaurant.all
      
        if params[:search].present?
          restaurants = restaurants.where("LOWER(name) LIKE ?", "%#{params[:search].downcase}%")
        end
      
        restaurants = restaurants.page(params[:page]).per(params[:per_page] || 10)
      
        render json: {
          data: restaurants,
          meta: {
            current_page: restaurants.current_page,
            total_pages: restaurants.total_pages,
            total_count: restaurants.total_count
          }
        }, status: :ok
    end
  
    # GET /restaurants/:id
    def show
      render json: @restaurant.to_json(include: :menu_items), status: :ok
    end
  
    # POST /restaurants
    def create
      restaurant = Restaurant.new(restaurant_params)
  
      if restaurant.save
        render json: restaurant, status: :created
      else
        render json: { errors: format_errors(restaurant) }, status: :unprocessable_entity
      end
    end
  
    # PUT /restaurants/:id
    def update
      if @restaurant.update(restaurant_params)
        render json: @restaurant, status: :ok
      else
        render json: { errors: format_errors(@restaurant) }, status: :unprocessable_entity
      end
    end
  
    # DELETE /restaurants/:id
    def destroy
      @restaurant.destroy
      head :no_content
    end
  
    private
  
    def set_restaurant
      @restaurant = Restaurant.find(params[:id])
    rescue ActiveRecord::RecordNotFound
      render json: { error: "Restaurant not found" }, status: :not_found
    end
  
    def restaurant_params
      params.permit(:name, :address, :phone, :opening_hours)
    end

    def format_errors(record)
      record.errors.to_hash(true)
    end
  end