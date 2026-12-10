Feedback.destroy_all
OrderItem.destroy_all
Order.destroy_all
Review.destroy_all
Product.destroy_all
Category.destroy_all
User.destroy_all

admin = User.create!(
  name: "Адміністратор",
  email: "admin@shop.ua",
  password: "password123",
  admin: true
)

user = User.create!(
  name: "Дмитро",
  email: "user@shop.ua",
  password: "password123",
  admin: false
)

trees = Category.create!(name: "Штучні ялинки")
lights = Category.create!(name: "Гірлянди та освітлення")
toys = Category.create!(name: "Ялинкові прикраси")
decor = Category.create!(name: "Новорічний декор")

p1 = Product.create!(
  title: "Ялинка лита «Карпатська» 180 см",
  description: "Густа зелена лита ялинка преміум-класу, не обсипається, гіпоалергенна, у комплекті металева підставка.",
  price: 3499.00,
  stock: 15,
  category: trees,
  image_url: "https://images.unsplash.com/photo-1543589077-47d81606c1bf?auto=format&fit=crop&w=600&q=80"
)

p2 = Product.create!(
  title: "Світлодіодна гірлянда «Роса» 20 м (Теплий білий)",
  description: "200 LED-лампочок на тонкому мідному дроті, 8 режимів світіння, живлення від USB або мережі.",
  price: 349.00,
  stock: 50,
  category: lights,
  image_url: "https://images.unsplash.com/photo-1512389142860-9c449e58a543?auto=format&fit=crop&w=600&q=80"
)

p3 = Product.create!(
  title: "Набір скляних кульок «Різдвяна класика» (12 шт.)",
  description: "Ручний розпис, діаметр 8 см, червоно-золота гама у подарунковій коробці.",
  price: 680.00,
  stock: 25,
  category: toys,
  image_url: "https://images.unsplash.com/photo-1513297887119-d46091b24bfa?auto=format&fit=crop&w=600&q=80"
)

p4 = Product.create!(
  title: "Різдвяний вінок на двері з шишками 45 см",
  description: "Декорований натуральними шишками, червоними ягодами та атласною стрічкою.",
  price: 890.00,
  stock: 10,
  category: decor,
  image_url: "https://images.unsplash.com/photo-1544273677-c433136021d4?auto=format&fit=crop&w=600&q=80"
)

Review.create!(
  user: user,
  product: p1,
  rating: 5,
  content: "Дуже пишна ялинка, виглядає як справжня! Швидка доставка."
)

puts "Базу успішно заповнено! Адмін: admin@shop.ua / password123"