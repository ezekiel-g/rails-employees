class EmployeesController < ApplicationController
  def index
    redirect_to root_path
  end

  def show
    @employee = Employee.find(params[:id])
    render :show
  end

  def new
    @employee = Employee.new
    render :new
  end

  def create
    @employee = Employee.new(employee_params)

    if @employee.save
      flash[:success] = 'Employee created successfully'
      redirect_to @employee
    else
      @employee.errors.full_messages.each do |message|
        flash[:error] = message
      end
      render :new
    end
  end

  def edit
    @employee = Employee.find(params[:id])
    render :edit
  end

  def update
    @employee = Employee.find(params[:id])

    if @employee.update(employee_params)
      flash[:success] = 'Employee updated successfully'
      redirect_to @employee
    else
      @employee.errors.full_messages.each do |message|
        flash[:error] = message
      end
      render :edit
    end
  end

  def destroy
    @employee = Employee.find(params[:id])
    @employee.destroy
    flash[:success] = 'Employee deleted successfully'
    redirect_to employees_path
  end

  private

  def employee_params
    params.require(:employee).permit(
      :first_name,
      :last_name,
      :title,
      :department_id,
      :email,
      :country_code,
      :phone_number,
      :is_active,
      :hire_date
    )
  end
end
