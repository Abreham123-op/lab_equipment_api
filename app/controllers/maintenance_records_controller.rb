class MaintenanceRecordsController < ApplicationController
  before_action :set_record, only: [:show, :update, :destroy]

  def index
    records = MaintenanceRecord.includes(:equipment)
    records = records.where(equipment_id: params[:equipment_id]) if params[:equipment_id].present?
    records = records.order(performed_at: :desc)
    render json: records.as_json(include: { equipment: { only: :name } })
  end

  def show
    render json: @record.as_json(include: { equipment: { only: :name } })
  end

  def create
    record = MaintenanceRecord.new(record_params)
    if record.save
      render json: record, status: :created
    else
      render json: { errors: record.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def update
    if @record.update(record_params)
      render json: @record
    else
      render json: { errors: @record.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def destroy
    @record.destroy
    head :no_content
  end

  private

  def set_record
    @record = MaintenanceRecord.find(params[:id])
  rescue ActiveRecord::RecordNotFound
    render json: { error: "Maintenance record not found" }, status: :not_found
  end

  def record_params
    params.require(:maintenance_record).permit(:description, :performed_at, :equipment_id)
  end
end