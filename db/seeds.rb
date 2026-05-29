# Categories
categories = [
  { name: "Computing" },
  { name: "Optics" },
  { name: "Networking" },
  { name: "Electronics" }
]
categories.each { |cat| Category.create!(cat) }

# Equipment
computing = Category.find_by(name: "Computing")
optics = Category.find_by(name: "Optics")
networking = Category.find_by(name: "Networking")
electronics = Category.find_by(name: "Electronics")

equipment_list = [
  { name: "Laptop Dell XPS", serial_number: "LAP-001", status: "available", category: computing },
  { name: "Microscope Nikon", serial_number: "MIC-042", status: "in_use", category: optics },
  { name: "Router Cisco", serial_number: "ROU-123", status: "maintenance", category: networking },
  { name: "Arduino Uno", serial_number: "ARD-999", status: "available", category: electronics },
  { name: "Oscilloscope", serial_number: "OSC-007", status: "in_use", category: electronics },
  { name: "Switch Netgear", serial_number: "SWT-456", status: "available", category: networking },
  { name: "Laser Module", serial_number: "LAS-888", status: "maintenance", category: optics },
  { name: "Raspberry Pi", serial_number: "RPI-321", status: "available", category: computing }
]

equipment_list.each { |eq| Equipment.create!(eq) }

# Maintenance records
laptop = Equipment.find_by(serial_number: "LAP-001")
microscope = Equipment.find_by(serial_number: "MIC-042")
router = Equipment.find_by(serial_number: "ROU-123")
arduino = Equipment.find_by(serial_number: "ARD-999")

maintenance_list = [
  { description: "Replaced battery", performed_at: 2.months.ago, equipment: laptop },
  { description: "Cleaned lenses", performed_at: 1.month.ago, equipment: microscope },
  { description: "Firmware upgrade", performed_at: 3.weeks.ago, equipment: router },
  { description: "Checked power supply", performed_at: 10.days.ago, equipment: router },
  { description: "Reinstalled OS", performed_at: 5.days.ago, equipment: laptop }
]

maintenance_list.each { |rec| MaintenanceRecord.create!(rec) }