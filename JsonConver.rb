require 'json'
user = {
  login: "Elena_User",
  email: "elena@example.com",
  scores: [10, 20, 30],
  active: true
}

puts "=== ПОЧАТОК ==="
puts "Наш Хеш (у пам'яті): #{user.inspect}"

# Використовується для передачі через Інтернет (API)

puts "\n---------------------------------------------------"
puts "1. ВАРІАНТ RAM (Імітація передачі даних в Інтернет)"
puts "---------------------------------------------------"

# 1. Серіалізація (Хеш -> Текст)
json_string = user.to_json
puts "КРОК А (Відправка): Перетворили у текст для передачі:"
puts json_string
puts "Тип даних: #{json_string.class}" # String

# 2. Десеріалізація (Текст -> Хеш)
# Уявіть, що цей текст прийшов на інший сервер
received_data = JSON.parse(json_string)
puts "\nКРОК Б (Отримання): Сервер отримав текст і перетворив назад у Хеш:"
puts "Login: #{received_data['login']}"
puts "Scores: #{received_data['scores'].inspect}"

# РОБОТА З ФАЙЛОМ (HDD/SSD)
# Використовується для збереження налаштувань або прогресу

puts "\n---------------------------------------------------"
puts "2. ВАРІАНТ ФАЙЛ (Збереження на диск)"
puts "---------------------------------------------------"

filename = "user_settings.json"

# 1. Запис у файл
puts "КРОК А: Записуємо дані у файл '#{filename}'..."
File.open(filename, "w") do |file|
  file.write(user.to_json)
end
puts "--> Файл успішно збережено на диску!"

# Перевірка: чи справді файл існує?
if File.exist?(filename)
  puts "--> Система підтверджує: Файл фізично існує."
  puts "--> Розмір файлу: #{File.size(filename)} байт."
end

# 2. Читання з файлу
puts "\nКРОК Б: Читаємо файл назад у програму..."
# Зчитуємо текст з файлу
file_content = File.read(filename)
# Перетворюємо текст у Хеш
saved_data = JSON.parse(file_content)

puts "Дані відновлено з диска!"
puts "Email: #{saved_data['email']}"
puts "Активний: #{saved_data['active']}"

