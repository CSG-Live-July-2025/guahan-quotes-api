# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).

# Clear existing quotes
Quote.destroy_all

# Guam-themed quotes
quotes = [
  { content: "Håfa Adai! Welcome to the island of Guam.", author: "Chamorro Greeting" },
  { content: "Keep shipping code, one commit at a time.", author: "CSG Philosophy" },
  { content: "Test in production? No, test > perfect.", author: "Code School of Guam" },
  { content: "I Manåmko' teach us: respect the wisdom of those who came before.", author: "Chamorro Tradition" },
  { content: "The ocean connects us all.", author: "Pacific Islander Wisdom" },
  { content: "Debugging is like being a detective in a crime movie where you're also the murderer.", author: "CSG Student" },
  { content: "Si Yu'os Ma'åse' - Thank you for learning with us.", author: "Code School of Guam" },
  { content: "In Guam, we don't just code. We create with island spirit.", author: "CSG Instructor" },
  { content: "The best way to predict the future is to build it.", author: "Tech Wisdom" },
  { content: "Inafa'maolek - let us make it good together.", author: "Chamorro Value" },
  { content: "Code with purpose, ship with pride.", author: "CSG Motto" },
  { content: "Every expert was once a beginner. Keep learning!", author: "Code School of Guam" },
  { content: "The palm trees bend but don't break. Be resilient like them.", author: "Island Wisdom" },
  { content: "Git commit -m 'island vibes only'", author: "CSG Developer" },
  { content: "Biba Guåhan! Long live Guam!", author: "Chamorro Pride" }
]

quotes.each do |quote_data|
  Quote.create!(quote_data)
end

puts "✅ Created #{Quote.count} quotes!"
puts "🌴 Håfa Adai from Code School of Guam!"
