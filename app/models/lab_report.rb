class LabReport < ApplicationRecord
  belongs_to :lab_order
  belongs_to :lab_technician
end
