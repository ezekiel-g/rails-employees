class Department < ApplicationRecord
  has_many :employees

  validates :name, presence: { message: 'required' }
  validates :name, format: {
    with: /\A[A-Za-z0-9\s\-'.,]{1,100}\z/,
    message: 'can be maximum 100 characters and can contain only ' \
             'letters, numbers, spaces, hyphens, apostrophes and periods',
    if: -> { name.present? }
  }

  validates :code, presence: { message: 'required' }
  validates :code, format: {
    with: /\A[A-Z0-9]{1,20}\z/,
    message: 'can be maximum 20 characters and can contain only ' \
             'numbers and capital letters',
    if: -> { code.present? }
  }
  validates :code, uniqueness: { message: 'taken' }

  validates :location, presence: { message: 'required' }
  validates :location, inclusion: {
    in: ['New York', 'San Francisco', 'London'],
    message: 'not currently valid',
    if: -> { location.present? }
  }

  validate :check_for_changes, on: :update

  private
  
  def check_for_changes
    if self.persisted? && !name_changed? && !code_changed? && !location_changed?
      errors.add(:base, 'No changes detected')
    end
  end
end
