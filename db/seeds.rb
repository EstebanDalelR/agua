user = User.find_or_create_by!(email: "admin@agua.com") do |u|
  u.password = "password123"
end

employees = [
  { name: "Carlos Méndez", personal_id: "1012345678", phone: "3101234567" },
  { name: "María González", personal_id: "1023456789", phone: "3202345678" },
  { name: "José Rodríguez", personal_id: "1034567890", phone: "3153456789" },
  { name: "Ana Martínez", personal_id: "1045678901", phone: "3174567890" },
  { name: "Luis Hernández", personal_id: "1056789012", phone: "3205678901" }
].map do |attrs|
  Employee.find_or_create_by!(personal_id: attrs[:personal_id]) do |e|
    e.name = attrs[:name]
    e.phone = attrs[:phone]
  end
end

vehicles = [
  { plate: "AB123CD", make: "Toyota", model: "Hilux", year: 2022, color: "Blanco", status: "active", current_location: "Planta principal" },
  { plate: "EF456GH", make: "Ford", model: "F-350", year: 2021, color: "Azul", status: "active", current_location: "Ruta norte" },
  { plate: "IJ789KL", make: "Chevrolet", model: "NPR", year: 2020, color: "Blanco", status: "maintenance", current_location: "Taller mecánico" },
  { plate: "MN012OP", make: "Toyota", model: "Dyna", year: 2023, color: "Gris", status: "active", current_location: "Zona sur" }
]

vehicles.each_with_index do |attrs, i|
  Vehicle.find_or_create_by!(plate: attrs[:plate]) do |v|
    v.assign_attributes(attrs)
    v.user = user
  end
end

products = [
  { name: "Bolsa 350mL", category: "bolsa", size: "350mL", stock: 500 },
  { name: "Bolsa 6L", category: "bolsa", size: "6L", stock: 200 },
  { name: "Botella 300mL", category: "botella", size: "300mL", stock: 350 },
  { name: "Botella 600mL", category: "botella", size: "600mL", stock: 280 },
  { name: "Garrafón", category: "garrafón", size: "18.9L", stock: 150 },
  { name: "Recarga de garrafón", category: "garrafón", size: "18.9L", stock: 80 }
]

products.each do |attrs|
  Product.find_or_create_by!(name: attrs[:name]) do |p|
    p.assign_attributes(attrs)
  end
end

clients = [
  { name: "Panadería El Trigal", rif: "900123456-1", phone: "3121234567", contact_person: "Rosa Pérez", address: "Cra. 7 #45-12, Centro Comercial Plaza, Local 5" },
  { name: "Hotel Las Palmas", rif: "900987654-2", phone: "3201112233", contact_person: "Fernando López", address: "Calle 10 #23-45, Chapinero" },
  { name: "Restaurante Don Julio", rif: "901122334-5", phone: "3151234567", contact_person: "Julio Ramírez", address: "Av. Principal #12-34, Edif. Sol, PB" },
  { name: "Oficinas Corp. Oriente", rif: "901556677-0", phone: "3111119988", contact_person: "Claudia Suárez", address: "Torre Empresarial, Piso 3, Oficina 3-A" },
  { name: "Familia Castillo", rif: nil, phone: "3109876543", contact_person: "Miguel Castillo", address: "Conjunto Res. Los Jardines, Casa 12" }
]

clients.each do |attrs|
  Client.find_or_create_by!(name: attrs[:name]) do |c|
    c.assign_attributes(attrs)
  end
end

if Sale.count == 0
  all_clients = Client.all.to_a
  all_employees = Employee.all.to_a
  all_vehicles = Vehicle.where(status: "active").to_a
  all_products = Product.all.to_a

  prices = {
    "Bolsa 350mL" => 500,
    "Bolsa 6L" => 2000,
    "Botella 300mL" => 1000,
    "Botella 600mL" => 1500,
    "Garrafón" => 15000,
    "Recarga de garrafón" => 8000
  }

  [
    { client: 0, employee: 0, vehicle: 0, date: 3.days.ago, status: "pagada", items: [ [ "Garrafón", 5 ], [ "Recarga de garrafón", 10 ] ] },
    { client: 1, employee: 1, vehicle: 1, date: 2.days.ago, status: "pagada", items: [ [ "Botella 600mL", 48 ], [ "Bolsa 350mL", 100 ] ] },
    { client: 2, employee: 2, vehicle: 2, date: 1.day.ago, status: "pendiente", items: [ [ "Bolsa 6L", 30 ], [ "Botella 300mL", 24 ] ] },
    { client: 3, employee: 0, vehicle: 0, date: Date.today, status: "pendiente", items: [ [ "Garrafón", 3 ], [ "Recarga de garrafón", 5 ], [ "Botella 600mL", 12 ] ] }
  ].each do |data|
    sale = Sale.create!(
      client: all_clients[data[:client]],
      employee: all_employees[data[:employee]],
      vehicle: all_vehicles[data[:vehicle] % all_vehicles.size],
      date: data[:date],
      status: data[:status],
      sale_items_attributes: data[:items].map { |name, qty|
        product = all_products.find { |p| p.name == name }
        { product: product, quantity: qty, unit_price: prices[name] }
      }
    )
  end
end

puts "Seed completado: #{User.count} usuario, #{Employee.count} empleados, #{Vehicle.count} vehículos, #{Product.count} productos, #{Client.count} clientes, #{Sale.count} ventas"
