# Command-line demo for ARA 5386 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5386"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5386.summary(lang)
puts Ara5386.privacy_note(lang)
puts
puts "== Ideas =="
Ara5386::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5386.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5386.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5386.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5386::Task.new("venue", true), Ara5386::Task.new("cake")]
guests = [Ara5386::Guest.new("Ana", 1, true), Ara5386::Guest.new("Bob", 1)]
moments = [Ara5386::Moment.new("19:00", "arrival"), Ara5386::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5386.tasks_done(tasks)}/#{tasks.size} (#{Ara5386.progress(Ara5386.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5386.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5386.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5386.budget_share(195.5, guests.size)}"
puts Ara5386.retrospective(moments, lang)
puts Ara5386.welcome("Allyson", lang)
