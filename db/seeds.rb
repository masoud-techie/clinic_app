# db/seeds.rb

puts "Seeding database..."

# Create roles
puts "Creating roles..."
Role.seed_roles

# Find roles
admin_role = Role.find_by(name: 'Admin')
receptionist_role = Role.find_by(name: 'Receptionist')
doctor_role = Role.find_by(name: 'Doctor')
nurse_role = Role.find_by(name: 'Nurse')
lab_tech_role = Role.find_by(name: 'Lab Technician')
patient_role = Role.find_by(name: 'Patient')

# Create admin user
puts "Creating admin..."
admin = User.create!(
  email: 'admin@clinic.com',
  password: 'password123',
  password_confirmation: 'password123'
)
admin.roles << admin_role

# Create receptionist
puts "Creating receptionist..."
receptionist = User.create!(
  email: 'receptionist@clinic.com',
  password: 'password123',
  password_confirmation: 'password123'
)
receptionist.roles << receptionist_role

# Create doctors
puts "Creating doctors..."
doctor1 = User.create!(
  email: 'dr.smith@clinic.com',
  password: 'password123',
  password_confirmation: 'password123'
)
doctor1.roles << doctor_role

doctor2 = User.create!(
  email: 'dr.jones@clinic.com',
  password: 'password123',
  password_confirmation: 'password123'
)
doctor2.roles << doctor_role

# Create nurse
puts "Creating nurse..."
nurse = User.create!(
  email: 'nurse@clinic.com',
  password: 'password123',
  password_confirmation: 'password123'
)
nurse.roles << nurse_role

# Create lab technician
puts "Creating lab technician..."
lab_tech = User.create!(
  email: 'lab@clinic.com',
  password: 'password123',
  password_confirmation: 'password123'
)
lab_tech.roles << lab_tech_role

# Create patients
puts "Creating patients..."
5.times do |i|
  patient = User.create!(
    email: "patient#{i+1}@example.com",
    password: 'password123',
    password_confirmation: 'password123'
  )
  patient.roles << patient_role

  # Create patient profile
  PatientProfile.create!(
    user: patient,
    full_name: Faker::Name.name,
    dob: Faker::Date.birthday(min_age: 18, max_age: 80),
    gender: [ 'Male', 'Female', 'Other' ].sample,
    phone: Faker::PhoneNumber.phone_number,
    address: Faker::Address.full_address,
    emergency_contact: Faker::Name.name,
    emergency_phone: Faker::PhoneNumber.phone_number,
    insurance_provider: [ 'Blue Cross', 'Aetna', 'United Healthcare', 'Cigna', nil ].sample
  )
end

# Create sample appointments
puts "Creating appointments..."
patients = User.joins(:roles).where(roles: { name: 'Patient' })
doctors = User.joins(:roles).where(roles: { name: 'Doctor' })

10.times do
  Appointment.create!(
    patient: patients.sample,
    provider: doctors.sample,
    appointment_date: Faker::Time.between(from: 1.week.ago, to: 2.weeks.from_now, format: :default),
    status: [ 'scheduled', 'checked_in', 'completed' ].sample,
    appointment_type: [ 'consultation', 'follow_up' ].sample,
    notes: Faker::Lorem.sentence
  )
end

puts "Seeding complete!"
puts ""
puts "Login credentials:"
puts "Admin: admin@clinic.com / password123"
puts "Receptionist: receptionist@clinic.com / password123"
puts "Doctor: dr.smith@clinic.com / password123"
puts "Nurse: nurse@clinic.com / password123"
puts "Lab Tech: lab@clinic.com / password123"
puts "Patient: patient1@example.com / password123"
