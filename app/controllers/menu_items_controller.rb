class MenuItemsController < ApplicationController
    before_action :set_restaurant, only: [:index, :create]
    before_action :set_menu_item, only: [:update, :destroy]
  
    # GET /restaurants/:id/menu_items
    def index
        items = @restaurant.menu_items

        items = items.where(category: params[:category]) if params[:category].present?
        
        if params[:search].present?
          items = items.where("name LIKE ?", "%#{params[:search]}%")
        end
      
        items = items.page(params[:page]).per(params[:per_page] || 10)
      
        render json: {
          data: items,
          meta: {
            current_page: items.current_page,
            total_pages: items.total_pages,
            total_count: items.total_count
          }
        }, status: :ok
    end
  
    # POST /restaurants/:id/menu_items
    def create
      item = @restaurant.menu_items.new(menu_item_params)
  
      if item.save
        render json: item, status: :created
      else
        render json: { errors: format_errors(item) }, status: :unprocessable_entity
      end
    end
  
    # PUT /menu_items/:id
    def update
      if @menu_item.update(menu_item_params)
        render json: @menu_item, status: :ok
      else
        render json: { errors: format_errors(@menu_item) }, status: :unprocessable_entity
      end
    end
  
    # DELETE /menu_items/:id
    def destroy
      @menu_item.destroy
      head :no_content
    end
  
    private
  
    def set_restaurant
      @restaurant = Restaurant.find(params[:restaurant_id])
    rescue ActiveRecord::RecordNotFound
      render json: { error: "Restaurant not found" }, status: :not_found
    end
  
    def set_menu_item
      @menu_item = MenuItem.find(params[:id])
    rescue ActiveRecord::RecordNotFound
      render json: { error: "Menu item not found" }, status: :not_found
    end
  
    def menu_item_params
      params.permit(:name, :description, :price, :category, :is_available)
    end

    def format_errors(record)
      record.errors.to_hash(true)
    end
  end