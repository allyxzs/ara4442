# Command-line demo for ARA 4442 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4442"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4442.summary(lang)
puts Ara4442.privacy_note(lang)
puts
puts "== Ideas =="
Ara4442::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4442.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4442.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4442.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4442::Task.new("venue", true), Ara4442::Task.new("cake")]
guests = [Ara4442::Guest.new("Ana", 1, true), Ara4442::Guest.new("Bob", 1)]
moments = [Ara4442::Moment.new("19:00", "arrival"), Ara4442::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4442.tasks_done(tasks)}/#{tasks.size} (#{Ara4442.progress(Ara4442.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4442.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4442.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4442.budget_share(195.5, guests.size)}"
puts Ara4442.retrospective(moments, lang)
puts Ara4442.welcome("Allyson", lang)
