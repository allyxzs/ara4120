# Command-line demo for ARA 4120 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4120"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4120.summary(lang)
puts Ara4120.privacy_note(lang)
puts
puts "== Ideas =="
Ara4120::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4120.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4120.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4120.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4120::Task.new("venue", true), Ara4120::Task.new("cake")]
guests = [Ara4120::Guest.new("Ana", 1, true), Ara4120::Guest.new("Bob", 1)]
moments = [Ara4120::Moment.new("19:00", "arrival"), Ara4120::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4120.tasks_done(tasks)}/#{tasks.size} (#{Ara4120.progress(Ara4120.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4120.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4120.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4120.budget_share(195.5, guests.size)}"
puts Ara4120.retrospective(moments, lang)
puts Ara4120.welcome("Allyson", lang)
