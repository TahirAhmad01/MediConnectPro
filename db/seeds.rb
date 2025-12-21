# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#

puts "Running seed files from db/seeds..."

seed_dir = File.join(__dir__, 'seeds')
seed_files = Dir[File.join(seed_dir, '*.rb')].sort

if seed_files.empty?
  puts "No seed files found in #{seed_dir}"
else
  seed_files.each do |file|
    puts "Loading #{File.basename(file)}..."
    load file
  end
end

puts "\nSeed data created successfully!"
puts "Login credentials:"
puts "  Admin: admin@madiconnect.com / password123"
puts "  Doctor: doctor@madiconnect.com / password123"
puts "  Patient: patient@madiconnect.com / password123"
