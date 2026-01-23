class AppointmentsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_appointment, only: [ :show, :edit, :update, :destroy, :check_in ]
  after_action :verify_authorized, except: :index
  after_action :verify_policy_scoped, only: :index

  def index
    @appointments = policy_scope(Appointment)
                     .includes(:patient, :provider)
                     .order(appointment_date: :desc)

    # Apply filters
    @appointments = @appointments.by_status(params[:status]) if params[:status].present?
    @appointments = @appointments.where(appointment_type: params[:type]) if params[:type].present?
  end

  def show
    authorize @appointment
    log_access("viewed")
  end

  def new
    @appointment = Appointment.new
    authorize @appointment
  end

  def create
    @appointment = Appointment.new(appointment_params)
    authorize @appointment

    # Auto-assign patient if current user is patient
    @appointment.patient = current_user if current_user.patient? && @appointment.patient.nil?

    if @appointment.save
      log_access("created")
      redirect_to @appointment, notice: "Appointment created successfully."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    authorize @appointment
  end

  def update
    authorize @appointment

    if @appointment.update(appointment_params)
      log_access("updated")
      redirect_to @appointment, notice: "Appointment updated successfully."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    authorize @appointment

    @appointment.update(status: :canceled)
    log_access("canceled")
    redirect_to appointments_url, notice: "Appointment canceled successfully."
  end

  def check_in
    authorize @appointment

    if @appointment.update(status: :checked_in)
      log_access("checked_in")
      redirect_to @appointment, notice: "Patient checked in successfully."
    else
      redirect_to @appointment, alert: "Failed to check in patient."
    end
  end

  private

  def set_appointment
    @appointment = Appointment.find(params[:id])
  end

  def appointment_params
    params.require(:appointment).permit(
      :patient_id, :provider_id, :appointment_date,
      :appointment_type, :notes
    )
  end

  # def log_access(action)
  #   AuditLog.create(
  #     user: current_user,
  #     action: action,
  #     resource_type: "Appointment",
  #     resource_id: @appointment.id,
  #     details: "Appointment ##{@appointment.id} #{action}",
  #     ip_address: request.remote_ip
  #   )
  # end
end
