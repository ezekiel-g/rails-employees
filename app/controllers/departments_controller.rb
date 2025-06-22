class DepartmentsController < ApplicationController
  def index
    redirect_to root_path
  end

  def show
    @department = Department.find(params[:id])
  end

  def new
    @department = Department.new
  end

  def create
    @department = Department.new(department_params)

    if @department.save
      flash[:success] = 'Department created successfully'
      redirect_to @department
    else
      @department.errors.full_messages.each do |message|
        flash[:error] = message
      end
      render :new
    end
  end

  def edit
    @department = Department.find(params[:id])
  end

  def update
    @department = Department.find(params[:id])

    if @department.update(department_params)
      flash[:success] = 'Department updated successfully'
      redirect_to @department
    else
      @department.errors.full_messages.each do |message|
        flash[:error] = message
      end
      render :edit
    end
  end

  def destroy
    @department = Department.find(params[:id])
    @department.destroy
    flash[:success] = 'Department deleted successfully'
    redirect_to departments_path
  end

  private

  def department_params
    params.require(:department).permit(:name, :code, :location, :is_active)
  end
end
