# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#

# Blood Groups
puts "Creating blood groups..."
%w[A+ A- B+ B- AB+ AB- O+ O-].each do |group|
	BloodGroup.find_or_create_by!(name: group)
end

# Sample Admin User
puts "Creating sample admin user..."
admin_user = User.find_or_create_by!(email: "admin@madiconnect.com") do |u|
	u.password = "password123"
	u.password_confirmation = "password123"
	u.role = "admin"
end

# Sample Doctor User
puts "Creating sample doctor user..."
doctor_user = User.find_or_create_by!(email: "doctor@madiconnect.com") do |u|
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

# Sample Patient User
puts "Creating sample patient user..."
patient_user = User.find_or_create_by!(email: "patient@madiconnect.com") do |u|
	u.password = "password123"
	u.password_confirmation = "password123"
	u.role = "patient"
end

Patient.find_or_create_by!(user: patient_user) do |p|
	p.full_name = "Jane Doe"
	p.age = 30
	p.gender = "Female"
	p.phone = "098-765-4321"
	p.blood_group = BloodGroup.find_by(name: "A+")
	p.address = "123 Main Street"
end

puts "Seed data created successfully!"
puts "Login credentials:"
puts "  Admin: admin@madiconnect.com / password123"
puts "  Doctor: doctor@madiconnect.com / password123"
puts "  Patient: patient@madiconnect.com / password123"
