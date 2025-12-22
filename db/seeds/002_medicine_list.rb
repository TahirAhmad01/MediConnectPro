# 002_medicine_list.rb - Create sample medicines in the catalog

puts "Seeding medicine list..."

medicines = [
  { name: "Paracetamol", dosage: "500mg" },
  { name: "Ibuprofen", dosage: "200mg" },
  { name: "Amoxicillin", dosage: "250mg" },
  { name: "Cetirizine", dosage: "10mg" },
  { name: "Omeprazole", dosage: "20mg" }
]

medicines.each do |m|
  Medicine.find_or_create_by!(name: m[:name]) do |med|
    med.dosage = m[:dosage]
  end
end

puts "Medicines seeded: #{medicines.length} medicines added to catalog"
