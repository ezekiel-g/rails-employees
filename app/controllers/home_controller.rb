class HomeController < ApplicationController
  def index
    @departments = Department.includes(:employees).order(:name)

    @departments.each do |department|
      department.employees = department.employees.order(:last_name)
    end
  end
end
