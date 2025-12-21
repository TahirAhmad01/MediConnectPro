# 003_blood_groups.rb - Seed standard blood groups

puts "Seeding blood groups..."
%w[A+ A- B+ B- AB+ AB- O+ O-].each do |group|
  BloodGroup.find_or_create_by!(name: group)
end

puts "Blood groups seeded"
