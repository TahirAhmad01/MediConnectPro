# 001_user.rb - Create sample users and associated records

puts "Seeding users..."

# Admin User
admin_user = User.find_or_create_by!(email: "admin@MediConnect.com") do |u|
  u.password = "password123"
  u.password_confirmation = "password123"
  u.role = "admin"
end

# Doctor User + Profile
doctor_user = User.find_or_create_by!(email: "doctor@MediConnect.com") do |u|
  u.password = "password123"
  u.password_confirmation = "password123"
  u.role = "doctor"
end

Doctor.find_or_create_by!(user: doctor_user) do |d|
  d.full_name = "Dr. John Smith"
  d.specialization = "General Medicine"
  d.phone = "123-456-7890"
  d.chamber = "Chamber 101, Main Hospital"
  d.status = "approved"
end

# Patient User + Profile
patient_user = User.find_or_create_by!(email: "patient@MediConnect.com") do |u|
  u.password = "password123"
  u.password_confirmation = "password123"
  u.role = "patient"
end

Patient.find_or_create_by!(user: patient_user) do |p|
  p.full_name = "Jane Doe"
  p.age = 30
  p.gender = "Female"
  p.phone = "098-765-4321"
  p.address = "123 Main Street"
  # Assign a blood group if available (optional)
  p.blood_group ||= BloodGroup.find_by(name: "A+")
end

puts "Users seeded: admin, doctor, patient"
