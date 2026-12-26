# Command-line demo for ARA 4348 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4348"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4348.summary(lang)
puts Ara4348.privacy_note(lang)
puts
puts "== Ideas =="
Ara4348::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4348.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4348.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4348.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4348::Task.new("venue", true), Ara4348::Task.new("cake")]
guests = [Ara4348::Guest.new("Ana", 1, true), Ara4348::Guest.new("Bob", 1)]
moments = [Ara4348::Moment.new("19:00", "arrival"), Ara4348::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4348.tasks_done(tasks)}/#{tasks.size} (#{Ara4348.progress(Ara4348.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4348.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4348.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4348.budget_share(195.5, guests.size)}"
puts Ara4348.retrospective(moments, lang)
puts Ara4348.welcome("Allyson", lang)
