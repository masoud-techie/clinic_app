class LabOrder < ApplicationRecord
  belongs_to :patient
  belongs_to :provider
end
