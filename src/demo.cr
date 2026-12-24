# Command-line demo for ARA 4039 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4039"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4039.summary(lang)
puts Ara4039.privacy_note(lang)
puts
puts "== Ideas =="
Ara4039::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4039.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4039.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4039.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4039::Task.new("venue", true), Ara4039::Task.new("cake")]
guests = [Ara4039::Guest.new("Ana", 1, true), Ara4039::Guest.new("Bob", 1)]
moments = [Ara4039::Moment.new("19:00", "arrival"), Ara4039::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4039.tasks_done(tasks)}/#{tasks.size} (#{Ara4039.progress(Ara4039.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4039.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4039.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4039.budget_share(195.5, guests.size)}"
puts Ara4039.retrospective(moments, lang)
puts Ara4039.welcome("Allyson", lang)
