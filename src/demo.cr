# Command-line demo for ARA 5277 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5277"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5277.summary(lang)
puts Ara5277.privacy_note(lang)
puts
puts "== Ideas =="
Ara5277::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5277.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5277.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5277.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5277::Task.new("venue", true), Ara5277::Task.new("cake")]
guests = [Ara5277::Guest.new("Ana", 1, true), Ara5277::Guest.new("Bob", 1)]
moments = [Ara5277::Moment.new("19:00", "arrival"), Ara5277::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5277.tasks_done(tasks)}/#{tasks.size} (#{Ara5277.progress(Ara5277.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5277.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5277.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5277.budget_share(195.5, guests.size)}"
puts Ara5277.retrospective(moments, lang)
puts Ara5277.welcome("Allyson", lang)
