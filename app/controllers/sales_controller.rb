class SalesController < ApplicationController
  before_action :authenticate_user!
  before_action :set_sale, only: %i[show edit update destroy]

  def index
    @sales = Sale.includes(:client, :employee, :sale_items).order(date: :desc)
  end

  def show
  end

  def new
    @sale = Sale.new(date: Date.today, status: "pendiente")
    @sale.sale_items.build
  end

  def create
    @sale = Sale.new(sale_params)

    if @sale.save
      redirect_to @sale, notice: "Venta creada."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    @sale.sale_items.build if @sale.sale_items.empty?
  end

  def update
    if @sale.update(sale_params)
      redirect_to @sale, notice: "Venta actualizada."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @sale.destroy
    redirect_to sales_path, notice: "Venta eliminada."
  end

  private

  def set_sale
    @sale = Sale.find(params[:id])
  end

  def sale_params
    params.require(:sale).permit(
      :client_id, :employee_id, :vehicle_id, :date, :status, :notes,
      sale_items_attributes: [:id, :product_id, :quantity, :unit_price, :_destroy]
    )
  end
end
