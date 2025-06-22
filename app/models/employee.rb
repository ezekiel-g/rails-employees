class Employee < ApplicationRecord
  belongs_to :department, optional: true

  validates :first_name, presence: { message: 'required' }
  validates :first_name, format: {
    with: /\A[A-Za-z\s'-]{1,100}\z/,
    message: 'can be maximum 100 characters and can contain only ' \
             'letters, apostrophes, hyphens and spaces between words',
    if: -> { first_name.present? }
  }

  validates :last_name, presence: { message: 'required' }
  validates :last_name, format: {
    with: /\A[A-Za-z\s'-]{1,100}\z/,
    message: 'can be maximum 100 characters and can contain only ' \
             'letters, apostrophes, hyphens and spaces between words',
    if: -> { last_name.present? }
  }

  validates :title, presence: { message: 'required' }
  validates :title, format: {
    with: /\A[A-Za-z\s'-]{1,100}\z/,
    message: 'can be maximum 100 characters and can contain only ' \
             'letters, apostrophes, hyphens and spaces between words',
    if: -> { title.present? }
  }

  validates :department_id, presence: { message: 'required' }
  validates :department_id, numericality: { 
    only_integer: true, greater_than: 0, 
    message: 'must be an integer greater than 0' 
  }, if: -> { department_id.present? }
  validates :department_id, inclusion: {
    in: ->(employee) { Department.pluck(:id) },
    message: 'invalid'
  }, if: -> { department_id.present? }

  validates :email, presence: { message: 'address required' }
  validates :email, format: {
    with: /\A[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}\z/,
    message: 'address must contain only letters, numbers, ' \
             'periods, underscores, hyphens, plus signs and percent ' \
             'signs before the "@", a domain name after the "@" and ' \
             'a valid domain extension (e.g. ".com", ".net", ".org") ' \
             'of at least two letters',
    if: -> { email.present? }
  }
  validates :email, uniqueness: { message: 'address taken' }

  validates :country_code, presence: { message: 'required' }
  validates :country_code, format: {
    with: /\A\d{1,4}\z/,
    message: 'must be between 1 and 4 digits and contain only digits',
    if: -> { country_code.present? }
  }

  validates :phone_number, presence: { message: 'required' }
  validates :phone_number, format: {
    with: /\A\d{7,15}\z/,
    message: 'must be between 7 and 15 digits and contain only digits',
    if: -> { phone_number.present? }
  }

  validates :is_active, inclusion: { 
    in: [false, true], 
    message: 'must be true or false' 
  }

  validates :hire_date, presence: { message: 'required' }

  validate :check_for_changes, on: :update

  private

  def check_for_changes
    if self.persisted? && 
      !first_name_changed? && 
      !last_name_changed? && 
      !title_changed? && 
      !department_id_changed? && 
      !email_changed? && 
      !country_code_changed? && 
      !phone_number_changed? && 
      !is_active_changed? && 
      !hire_date_changed?
      errors.add(:base, 'No changes detected')
    end
  end
end
