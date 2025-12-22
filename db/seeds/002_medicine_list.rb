# 002_medicine_list.rb - Create sample medicines in the catalog

puts "Seeding medicine list..."

medicines = [
  { name: "Paracetamol", dosage: "500mg", frequency: "Twice daily" },
  { name: "Ibuprofen", dosage: "200mg", frequency: "After meals" },
  { name: "Amoxicillin", dosage: "250mg", frequency: "Three times daily" },
  { name: "Cetirizine", dosage: "10mg", frequency: "Once at night" },
  { name: "Omeprazole", dosage: "20mg", frequency: "Once daily" }
]

medicines.each do |m|
  Medicine.find_or_create_by!(name: m[:name]) do |med|
    med.dosage = m[:dosage]
    med.frequency = m[:frequency]
  end
end

puts "Medicines seeded: #{medicines.length} medicines added to catalog"
