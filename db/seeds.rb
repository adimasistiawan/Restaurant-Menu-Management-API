MenuItem.destroy_all
Restaurant.destroy_all

puts "Seeding restaurants..."

r1 = Restaurant.create!(
  name: "Warung Nusantara",
  address: "Jakarta",
  phone: "08123456789",
  opening_hours: "08:00 - 22:00"
)

r1.menu_items.create!([
  {
    name: "Nasi Goreng",
    description: "Fried rice with egg and chicken",
    price: 20000,
    category: "main",
    is_available: true
  },
  {
    name: "Mie Goreng",
    description: "Fried noodles",
    price: 18000,
    category: "main",
    is_available: true
  },
  {
    name: "Es Teh",
    description: "Iced tea",
    price: 5000,
    category: "drink",
    is_available: true
  },
  {
    name: "Pisang Goreng",
    description: "Fried banana",
    price: 10000,
    category: "dessert",
    is_available: true
  },
  {
    name: "Tempe Mendoan",
    description: "Fried tempeh",
    price: 12000,
    category: "appetizer",
    is_available: true
  }
])

r2 = Restaurant.create!(
  name: "Western Delight",
  address: "Bandung",
  phone: "08987654321",
  opening_hours: "10:00 - 23:00"
)

r2.menu_items.create!([
  {
    name: "Burger",
    description: "Beef burger with cheese",
    price: 50000,
    category: "main",
    is_available: true
  },
  {
    name: "Pizza",
    description: "Pepperoni pizza",
    price: 80000,
    category: "main",
    is_available: true
  },
  {
    name: "French Fries",
    description: "Crispy fries",
    price: 25000,
    category: "appetizer",
    is_available: true
  },
  {
    name: "Ice Cream",
    description: "Vanilla ice cream",
    price: 20000,
    category: "dessert",
    is_available: true
  },
  {
    name: "Cola",
    description: "Cold soft drink",
    price: 15000,
    category: "drink",
    is_available: true
  }
])

puts "Seeding completed ✅"