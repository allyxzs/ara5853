# Command-line demo for ARA 5853 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5853"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5853.summary(lang)
puts Ara5853::FUNC[lang]
puts Ara5853.privacy_note(lang)
puts
puts "== Ideas =="
Ara5853::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5853.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Sky notes =="
Ara5853.sky_notes(lang).each { |note| puts "* #{note}" }
puts
puts "Moon illumination at 7.4 days: #{Ara5853.moon_illumination(7.4)}%"
puts "Magnification 1200mm/25mm: #{Ara5853.magnification(1200.0, 25.0)}x"
puts "Exit pupil 200mm at 48x: #{Ara5853.exit_pupil(200.0, 48.0)}mm"
puts "Rule of 500 at 24mm: #{Ara5853.exposure_seconds(24.0)}s"
puts "Bortle 4: #{Ara5853.bortle_label(4, lang)}"
tasks = [Ara5853::Task.new("targets", true), Ara5853::Task.new("gear")]
records = [Ara5853::Record.new("Orion", 1, true), Ara5853::Record.new("Crux", 1)]
moments = [Ara5853::Moment.new("21:00", "start"), Ara5853::Moment.new("23:30", "milky way")]
puts "Tasks: #{Ara5853.tasks_done(tasks)}/#{tasks.size}"
puts "Records checked: #{Ara5853.checked_count(records)}/#{records.size}"
puts Ara5853.retrospective(moments, lang)
