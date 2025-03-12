# frozen_string_literal: true

class MilkshakesController < ApplicationController

  def index
    vegetarian = if params[:vegetarian] == "no"; false else true end
    @menu_items = Milkshake.all
    @menu_items = @menu_items.where(category: params[:category]) if params[:category].present? && params[:category] != "all"
    @menu_items = @menu_items.where(vegetarian: vegetarian) if params[:vegetarian].present?
    @menu_items = @menu_items.where("price <= ?", params[:price]) if params[:price].present?
    @categories = MilkshakeCategories.options
    respond_to do |format|
      format.html
      format.turbo_stream {
        render turbo_stream: turbo_stream.replace(
          "menu",
          partial: "milkshakes/milkshake", locals: { items: @menu_items }
        )
      }
    end
  end

  def new
    @milkshake = Milkshake.new
    @categories = MilkshakeCategories.options
  end

  def create
    @milkshake = Milkshake.new(milkshake_params)
    if @milkshake.save
      respond_to do |format|
        format.turbo_stream
        format.html { redirect_to milkshakes_path, notice: "Milkshake created successfully!" }
      end
    else
      render :new, status: :unprocessable_entity
    end
  end

  private

  def milkshake_params
    params.require(:milkshake).permit(:name, :price, :category, :vegetarian, :image)
  end
end
