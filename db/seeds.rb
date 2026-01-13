# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).

# Create hangar
hangar = Hangar.find_or_create_by!(name: "Main Hangar") do |h|
  h.width = 100.0
  h.height = 50.0
end

# Create aircraft types with realistic top-down airplane SVG shapes
c172 = AircraftType.find_or_create_by!(model: "C172") do |at|
  at.manufacturer = "Cessna"
  at.length = 8.28
  at.wingspan = 11.0
  # Realistic single-engine propeller aircraft (top view)
  at.svg_shape = '<g class="aircraft-body" transform="translate(0, 0)">
    <!-- Fuselage (main body) -->
    <ellipse cx="0" cy="0" rx="0.8" ry="4.0" fill="#E8F4FD" stroke="#2563EB" stroke-width="0.15"/>
    <!-- Wings -->
    <rect x="-5.5" y="-0.5" width="11" height="1" rx="0.3" fill="#3B82F6" stroke="#1E40AF" stroke-width="0.12"/>
    <!-- Tail wing -->
    <rect x="-2" y="-3.5" width="4" height="0.6" rx="0.2" fill="#3B82F6" stroke="#1E40AF" stroke-width="0.12"/>
    <!-- Tail fin -->
    <path d="M -0.4 -3.8 L 0.4 -3.8 L 0.4 -4.5 L 0 -5 L -0.4 -4.5 Z" fill="#3B82F6" stroke="#1E40AF" stroke-width="0.12"/>
    <!-- Engine/Propeller area -->
    <circle cx="0" cy="3.5" r="0.6" fill="#1E40AF" stroke="#1E3A8A" stroke-width="0.1"/>
    <line x1="-0.8" y1="3.5" x2="0.8" y2="3.5" stroke="#94A3B8" stroke-width="0.15" stroke-linecap="round"/>
    <line x1="0" y1="2.7" x2="0" y2="4.3" stroke="#94A3B8" stroke-width="0.15" stroke-linecap="round"/>
    <!-- Cockpit windows -->
    <ellipse cx="0" cy="1.5" rx="0.5" ry="0.7" fill="#60A5FA" opacity="0.6"/>
    <ellipse cx="0" cy="-0.5" rx="0.4" ry="0.5" fill="#60A5FA" opacity="0.5"/>
  </g>'
end

pa28 = AircraftType.find_or_create_by!(model: "PA28") do |at|
  at.manufacturer = "Piper"
  at.length = 7.32
  at.wingspan = 10.72
  # Low-wing single-engine aircraft (top view)
  at.svg_shape = '<g class="aircraft-body" transform="translate(0, 0)">
    <!-- Fuselage -->
    <ellipse cx="0" cy="0" rx="0.75" ry="3.6" fill="#FEF3C7" stroke="#F59E0B" stroke-width="0.15"/>
    <!-- Wings (low-wing design) -->
    <rect x="-5.36" y="0.3" width="10.72" height="0.9" rx="0.3" fill="#FBBF24" stroke="#D97706" stroke-width="0.12"/>
    <!-- Tail wing -->
    <rect x="-1.8" y="-3.2" width="3.6" height="0.55" rx="0.2" fill="#FBBF24" stroke="#D97706" stroke-width="0.12"/>
    <!-- Tail fin -->
    <path d="M -0.35 -3.5 L 0.35 -3.5 L 0.35 -4.2 L 0 -4.6 L -0.35 -4.2 Z" fill="#FBBF24" stroke="#D97706" stroke-width="0.12"/>
    <!-- Engine -->
    <circle cx="0" cy="3.2" r="0.55" fill="#D97706" stroke="#B45309" stroke-width="0.1"/>
    <line x1="-0.7" y1="3.2" x2="0.7" y2="3.2" stroke="#78716C" stroke-width="0.12" stroke-linecap="round"/>
    <line x1="0" y1="2.5" x2="0" y2="3.9" stroke="#78716C" stroke-width="0.12" stroke-linecap="round"/>
    <!-- Cockpit -->
    <ellipse cx="0" cy="1.3" rx="0.45" ry="0.65" fill="#FCD34D" opacity="0.6"/>
    <ellipse cx="0" cy="-0.3" rx="0.38" ry="0.48" fill="#FCD34D" opacity="0.5"/>
  </g>'
end

beechcraft = AircraftType.find_or_create_by!(model: "Bonanza") do |at|
  at.manufacturer = "Beechcraft"
  at.length = 8.38
  at.wingspan = 10.21
  # V-tail aircraft (top view)
  at.svg_shape = '<g class="aircraft-body" transform="translate(0, 0)">
    <!-- Fuselage -->
    <ellipse cx="0" cy="0" rx="0.82" ry="4.1" fill="#F0FDF4" stroke="#10B981" stroke-width="0.15"/>
    <!-- Wings -->
    <rect x="-5.1" y="-0.3" width="10.2" height="0.95" rx="0.3" fill="#34D399" stroke="#059669" stroke-width="0.12"/>
    <!-- V-Tail (distinctive Bonanza feature) -->
    <path d="M -0.35 -3.8 L -1.8 -4.8 L -1.6 -4.5 L -0.3 -3.6 Z" fill="#34D399" stroke="#059669" stroke-width="0.12"/>
    <path d="M 0.35 -3.8 L 1.8 -4.8 L 1.6 -4.5 L 0.3 -3.6 Z" fill="#34D399" stroke="#059669" stroke-width="0.12"/>
    <!-- Engine -->
    <circle cx="0" cy="3.6" r="0.58" fill="#059669" stroke="#047857" stroke-width="0.1"/>
    <line x1="-0.75" y1="3.6" x2="0.75" y2="3.6" stroke="#6B7280" stroke-width="0.13" stroke-linecap="round"/>
    <line x1="0" y1="2.85" x2="0" y2="4.35" stroke="#6B7280" stroke-width="0.13" stroke-linecap="round"/>
    <!-- Cockpit -->
    <ellipse cx="0" cy="1.6" rx="0.5" ry="0.72" fill="#6EE7B7" opacity="0.6"/>
    <ellipse cx="0" cy="-0.2" rx="0.42" ry="0.52" fill="#6EE7B7" opacity="0.5"/>
  </g>'
end

# Create aircraft
aircraft1 = Aircraft.find_or_create_by!(tail_number: "N12345") do |a|
  a.aircraft_type_id = c172.id
  a.status = "in_service"
end

aircraft2 = Aircraft.find_or_create_by!(tail_number: "N67890") do |a|
  a.aircraft_type_id = pa28.id
  a.status = "in_service"
end

aircraft3 = Aircraft.find_or_create_by!(tail_number: "N11111") do |a|
  a.aircraft_type_id = beechcraft.id
  a.status = "in_service"
end

# Create initial hangar positions
HangarPosition.find_or_create_by!(hangar_id: hangar.id, aircraft_id: aircraft1.id) do |hp|
  hp.x = 10.0
  hp.y = 10.0
  hp.rotation = 0.0
  hp.start_date = Date.today
end

HangarPosition.find_or_create_by!(hangar_id: hangar.id, aircraft_id: aircraft2.id) do |hp|
  hp.x = 30.0
  hp.y = 10.0
  hp.rotation = 0.0
  hp.start_date = Date.today
end

HangarPosition.find_or_create_by!(hangar_id: hangar.id, aircraft_id: aircraft3.id) do |hp|
  hp.x = 50.0
  hp.y = 10.0
  hp.rotation = 0.0
  hp.start_date = Date.today
end

puts "Data seeded"