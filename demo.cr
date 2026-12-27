# Command-line demo for ARA 5506 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5506"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5506.summary(lang)
puts Ara5506.privacy_note(lang)
puts
puts "== Ideas =="
Ara5506::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5506.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5506.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5506.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5506::Task.new("venue", true), Ara5506::Task.new("cake")]
guests = [Ara5506::Guest.new("Ana", 1, true), Ara5506::Guest.new("Bob", 1)]
moments = [Ara5506::Moment.new("19:00", "arrival"), Ara5506::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5506.tasks_done(tasks)}/#{tasks.size} (#{Ara5506.progress(Ara5506.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5506.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5506.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5506.budget_share(195.5, guests.size)}"
puts Ara5506.retrospective(moments, lang)
puts Ara5506.welcome("Allyson", lang)
