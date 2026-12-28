# Command-line demo for ARA 5625 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5625"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5625.summary(lang)
puts Ara5625.privacy_note(lang)
puts
puts "== Ideas =="
Ara5625::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5625.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5625.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5625.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5625::Task.new("venue", true), Ara5625::Task.new("cake")]
guests = [Ara5625::Guest.new("Ana", 1, true), Ara5625::Guest.new("Bob", 1)]
moments = [Ara5625::Moment.new("19:00", "arrival"), Ara5625::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5625.tasks_done(tasks)}/#{tasks.size} (#{Ara5625.progress(Ara5625.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5625.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5625.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5625.budget_share(195.5, guests.size)}"
puts Ara5625.retrospective(moments, lang)
puts Ara5625.welcome("Allyson", lang)
