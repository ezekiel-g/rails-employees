# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

# Clear existing records to avoid duplicates when re-seeding
Department.destroy_all
Employee.destroy_all

# Create departments
sales = Department.create(name: 'Sales', code: 'SLS01', location: 'New York', is_active: true)
marketing = Department.create(name: 'Marketing', code: 'MKT01', location: 'New York', is_active: true)
engineering = Department.create(name: 'Engineering', code: 'ENG01', location: 'London', is_active: true)
hr = Department.create(name: 'HR', code: 'HR01', location: 'San Francisco', is_active: true)

# Sales department
Employee.create([
  { first_name: 'John', last_name: 'Doe', title: 'Sales Manager', department: sales, email: 'john.doe@example.com', country_code: '1', phone_number: '5551234567', is_active: true, hire_date: '2021-03-15' },
  { first_name: 'Jane', last_name: 'Smith', title: 'Sales Representative', department: sales, email: 'jane.smith@example.com', country_code: '1', phone_number: '5552345678', is_active: true, hire_date: '2020-07-25' },
  { first_name: 'Alice', last_name: 'Johnson', title: 'Sales Associate', department: sales, email: 'alice.johnson@example.com', country_code: '1', phone_number: '5553456789', is_active: true, hire_date: '2019-11-02' },
  { first_name: 'Bob', last_name: 'Brown', title: 'Sales Representative', department: sales, email: 'bob.brown@example.com', country_code: '1', phone_number: '5554567890', is_active: true, hire_date: '2022-01-12' },
  { first_name: 'Charlie', last_name: 'Davis', title: 'Sales Associate', department: sales, email: 'charlie.davis@example.com', country_code: '1', phone_number: '5555678901', is_active: true, hire_date: '2021-06-10' },
  { first_name: 'David', last_name: 'Schmidt', title: 'Sales Coordinator', department: sales, email: 'david.schmidt@example.com', country_code: '49', phone_number: '5556789012', is_active: true, hire_date: '2020-02-28' }
])

# Marketing department
Employee.create([
  { first_name: 'William', last_name: 'Scott', title: 'Marketing Manager', department: marketing, email: 'william.scott@example.com', country_code: '1', phone_number: '5551236547', is_active: true, hire_date: '2021-05-05' },
  { first_name: 'Olivia', last_name: 'Koch', title: 'Marketing Specialist', department: marketing, email: 'olivia.koch@example.com', country_code: '49', phone_number: '5552347658', is_active: true, hire_date: '2020-08-20' },
  { first_name: 'James', last_name: 'Baker', title: 'Marketing Coordinator', department: marketing, email: 'james.baker@example.com', country_code: '49', phone_number: '5553458769', is_active: true, hire_date: '2022-06-12' },
  { first_name: 'Charlotte', last_name: 'Gonzalez', title: 'Senior Marketing Strategist', department: marketing, email: 'charlotte.gonzalez@example.com', country_code: '34', phone_number: '5554569870', is_active: true, hire_date: '2019-04-08' },
  { first_name: 'Emma', last_name: 'Martinez', title: 'Marketing Specialist', department: marketing, email: 'emma.martinez@example.com', country_code: '1', phone_number: '5555670981', is_active: true, hire_date: '2021-11-30' },
  { first_name: 'Noah', last_name: 'Taylor', title: 'Marketing Analyst', department: marketing, email: 'noah.taylor@example.com', country_code: '1', phone_number: '5556781092', is_active: true, hire_date: '2020-07-16' },
  { first_name: 'Mia', last_name: 'Davis', title: 'Marketing Assistant', department: marketing, email: 'mia.davis@example.com', country_code: '49', phone_number: '5557892103', is_active: true, hire_date: '2019-09-01' },
  { first_name: 'Lucas', last_name: 'Clark', title: 'Junior Marketing Coordinator', department: marketing, email: 'lucas.clark@example.com', country_code: '1', phone_number: '5558903214', is_active: true, hire_date: '2021-10-05' },
  { first_name: 'Harper', last_name: 'Allen', title: 'Digital Marketing Specialist', department: marketing, email: 'harper.allen@example.com', country_code: '34', phone_number: '5559014325', is_active: true, hire_date: '2022-01-18' }
])

# Engineering department
Employee.create([
  { first_name: 'Emma', last_name: 'Williams', title: 'Software Engineer', department: engineering, email: 'emma.williams@example.com', country_code: '1', phone_number: '5551231234', is_active: true, hire_date: '2021-03-10' },
  { first_name: 'Oliver', last_name: 'Miller', title: 'Senior Software Engineer', department: engineering, email: 'oliver.miller@example.com', country_code: '1', phone_number: '5552342345', is_active: true, hire_date: '2020-06-15' },
  { first_name: 'Liam', last_name: 'Wilson', title: 'Engineering Lead', department: engineering, email: 'liam.wilson@example.com', country_code: '1', phone_number: '5553453456', is_active: true, hire_date: '2019-12-01' },
  { first_name: 'Sophia', last_name: 'Nguyen', title: 'Junior Software Engineer', department: engineering, email: 'sophia.nguyen@example.com', country_code: '61', phone_number: '5554564567', is_active: true, hire_date: '2022-02-10' },
  { first_name: 'Mason', last_name: 'Santos', title: 'Software Engineer', department: engineering, email: 'mason.santos@example.com', country_code: '1', phone_number: '5555675678', is_active: true, hire_date: '2021-07-15' },
  { first_name: 'Isabella', last_name: 'Klein', title: 'Frontend Developer', department: engineering, email: 'isabella.klein@example.com', country_code: '49', phone_number: '5556786789', is_active: true, hire_date: '2020-09-20' },
  { first_name: 'Elijah', last_name: 'Schneider', title: 'Backend Developer', department: engineering, email: 'elijah.schneider@example.com', country_code: '49', phone_number: '5557897890', is_active: true, hire_date: '2021-11-05' },
  { first_name: 'Ava', last_name: 'Jackson', title: 'Software Engineer', department: engineering, email: 'ava.jackson@example.com', country_code: '1', phone_number: '5558908901', is_active: true, hire_date: '2019-03-25' },
  { first_name: 'James', last_name: 'Garcia', title: 'DevOps Engineer', department: engineering, email: 'james.garcia@example.com', country_code: '1', phone_number: '5559019012', is_active: true, hire_date: '2022-01-15' },
  { first_name: 'Ethan', last_name: 'Santos', title: 'QA Engineer', department: engineering, email: 'ethan.santos@example.com', country_code: '55', phone_number: '5555678765', is_active: true, hire_date: '2021-10-01' }
])

# HR department
Employee.create([
  { first_name: 'Lucas', last_name: 'Harris', title: 'HR Manager', department: hr, email: 'lucas.harris@example.com', country_code: '1', phone_number: '5551234321', is_active: true, hire_date: '2021-02-01' },
  { first_name: 'Mia', last_name: 'Lopez', title: 'HR Specialist', department: hr, email: 'mia.lopez@example.com', country_code: '1', phone_number: '5552345432', is_active: true, hire_date: '2020-04-05' },
  { first_name: 'Benjamin', last_name: 'Rodriguez', title: 'HR Coordinator', department: hr, email: 'benjamin.rodriguez@example.com', country_code: '1', phone_number: '5553456543', is_active: true, hire_date: '2022-03-15' },
  { first_name: 'Harper', last_name: 'Weber', title: 'Senior HR Manager', department: hr, email: 'harper.weber@example.com', country_code: '49', phone_number: '5554567654', is_active: true, hire_date: '2019-09-25' },
  { first_name: 'Zoe', last_name: 'Martin', title: 'HR Assistant', department: hr, email: 'zoe.martin@example.com', country_code: '1', phone_number: '5556789876', is_active: true, hire_date: '2020-11-18' }
])
