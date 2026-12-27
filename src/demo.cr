# Command-line demo for ARA 5482 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5482"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5482.summary(lang)
puts Ara5482.privacy_note(lang)
puts
puts "== Ideas =="
Ara5482::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5482.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5482.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5482.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5482::Task.new("venue", true), Ara5482::Task.new("cake")]
guests = [Ara5482::Guest.new("Ana", 1, true), Ara5482::Guest.new("Bob", 1)]
moments = [Ara5482::Moment.new("19:00", "arrival"), Ara5482::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5482.tasks_done(tasks)}/#{tasks.size} (#{Ara5482.progress(Ara5482.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5482.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5482.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5482.budget_share(195.5, guests.size)}"
puts Ara5482.retrospective(moments, lang)
puts Ara5482.welcome("Allyson", lang)
