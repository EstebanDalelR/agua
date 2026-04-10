class PagesController < ApplicationController
  before_action :authenticate_user!, only: :dash

  def index
    redirect_to dash_path if user_signed_in?
  end

  def dash
    @start_date = params[:start_date].present? ? Date.parse(params[:start_date]) : Date.today.beginning_of_month
    @end_date = params[:end_date].present? ? Date.parse(params[:end_date]) : Date.today
    @status_filter = params[:status]
    @client_filter = params[:client_id]

    @sales = Sale.includes(:client, :employee, :sale_items)
                 .where(date: @start_date..@end_date)
    @sales = @sales.where(status: @status_filter) if @status_filter.present?
    @sales = @sales.where(client_id: @client_filter) if @client_filter.present?

    @total_revenue = @sales.sum(:total)
    @sales_count = @sales.count
    @paid_count = @sales.where(status: "pagada").count
    @pending_count = @sales.where(status: "pendiente").count
    @pending_revenue = @sales.where(status: "pendiente").sum(:total)
    @avg_sale = @sales_count > 0 ? @total_revenue / @sales_count : 0

    @top_products = SaleItem.joins(:sale, :product)
                            .where(sales: { date: @start_date..@end_date })
                            .group("products.name")
                            .order("sum_quantity DESC")
                            .limit(5)
                            .sum(:quantity)

    @top_clients = Sale.joins(:client)
                       .where(date: @start_date..@end_date)
                       .group("clients.name")
                       .order("sum_total DESC")
                       .limit(5)
                       .sum(:total)

    @recent_sales = @sales.order(date: :desc).limit(10)

    @low_stock = Product.where("stock <= ?", 20).order(:stock)
  end
end
