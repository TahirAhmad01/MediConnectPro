# 002_medicine_list.rb - Create sample medicines for the demo patient

puts "Seeding medicine list..."

patient_user = User.find_by(email: "patient@madiconnect.com")
patient = patient_user && Patient.find_by(user: patient_user)

if patient
  medicines = [
    { name: "Paracetamol", dosage: "500mg", frequency: "Twice daily" },
    { name: "Ibuprofen", dosage: "200mg", frequency: "After meals" },
    { name: "Amoxicillin", dosage: "250mg", frequency: "Three times daily" },
    { name: "Cetirizine", dosage: "10mg", frequency: "Once at night" },
    { name: "Omeprazole", dosage: "20mg", frequency: "Once daily" }
  ]

  medicines.each do |m|
    Medicine.find_or_create_by!(patient: patient, name: m[:name]) do |med|
      med.dosage = m[:dosage]
      med.frequency = m[:frequency]
      med.start_date = Date.today
      med.end_date = Date.today + 7
    end
  end

  puts "Medicines seeded for patient: #{patient.full_name}"
else
  puts "Skipping medicine seeds: demo patient not found"
end
