require 'nokogiri'
page = Nokogiri::HTML(File.read(ARGV.fetch(0)))
text = page.at_css('body').text.gsub(/\s+/, ' ')
abort 'stale professional identity' unless page.at_css('title').text == 'Vincent Pang | AI Engineer'
abort 'old/student copy' if text.match?(/undergrad|summer of 2024|penultimate|CAP 4\.4/i)
abort 'skill ratings' if page.css('#technical-skills, #skills').text.match?(/\d+%/)
['May 2025 – Present', 'Jan 2024 – Dec 2024', 'Honours (Distinction)', 'NUS Overseas Colleges'].each do |phrase|
  abort "missing: #{phrase}" unless text.include?(phrase)
end
abort 'experience must lead' unless text.index('Experience') && text.index('Selected projects') && text.index('Experience') < text.index('Selected projects')
abort 'use name without tagline' unless page.at_css('h1').text == 'Vincent Pang' && !text.include?('How often do you')
portfolio = page.at_css('main .portfolio')
notes = portfolio.css('#engineering article').map(&:text)
abort 'expected three engineering notes' unless notes.length == 3
abort 'missing stakeholder or delivery experience' unless ['requirements', 'sprints', 'Triton'].all? { |term| notes[0].include?(term) }
abort 'missing multimodal comparison' unless ['zero-shot', 'vLLM', 'recall'].all? { |term| notes[1].include?(term) }
abort 'missing application architecture or benchmark' unless ['open-source', 'Kubernetes', 'MongoDB', '60%'].all? { |term| notes[2].include?(term) }
about = portfolio.at_css('#about')
abort 'missing personal section' unless about && about.at_css('h2').text == 'A little bit more about me'
abort 'missing sports or diving' unless ['2XU', 'Singapore', 'half marathon', 'diving', 'Sipadan', 'Bali'].all? { |term| about.text.include?(term) }
abort 'missing personal stories' unless ['Stockholm', 'Raffles Hall', 'softball', 'Minor in Data Engineering'].all? { |phrase| portfolio.text.include?(phrase) }
anchors = portfolio.css('nav a').map { |a| a['href'] }
abort 'invalid section links' unless anchors == ['#work', '#engineering', '#study', '#about'] && anchors.all? { |target| page.css(target).size == 1 }
abort 'missing visible chronology' unless portfolio.css('#work h3').map(&:text) == page.css('#experience h3').map(&:text)
abort 'missing case analysis' unless portfolio.text.include?('TeraSi') && portfolio.text.include?('outsourcing')
photo = portfolio.at_css('figure img')
abort 'missing team photo' unless photo && !photo['alt'].empty? && File.file?(File.join(File.dirname(ARGV.first), photo['src']))
puts 'Story OK'

abort 'missing resume hierarchy' unless page.css('h1').map(&:text) == ['Vincent Pang'] && page.css('main .paper section > h2').map(&:text) == ['Experience', 'Selected projects', 'Technical skills', 'Education']
abort 'incorrect job order' unless page.css('#experience h3').map(&:text) == ['AI Engineer', 'Software and Business Intern', 'Digital Intern', 'Cybersecurity Analyst']
examples = page.css('#experience article').first.css('li').map(&:text).join(' ')
['cross-validation', 'multimodal', 'repair pass'].each do |method|
  abort "missing technical example: #{method}" unless examples.include?(method)
end
abort 'missing minor' unless page.at_css('#education').text.include?('Minor in Data Engineering')
links = page.css('header nav a, .paper a').map { |a| [a.text.strip, a['href']] }
abort 'unexpected public links' unless links == [
  ['vpang.ck@gmail.com', 'mailto:vpang.ck@gmail.com'],
  ['LinkedIn', 'https://www.linkedin.com/in/vincent-pang-391222234/'],
  ['GitHub', 'https://github.com/securespider'],
  ['Download résumé', '/assets/Vincent-Pang.pdf'],
  ['Tasked', 'https://github.com/securespider/Tasked']
]
abort 'unexpected scripts' unless page.css('body script').empty?
portrait = page.at_css('header img')
abort 'missing portrait' unless portrait && portrait['alt'] == 'Vincent Pang' && File.file?(File.join(File.dirname(ARGV.first), portrait['src']))
puts 'Structure OK'

sheet = page.at_css('link[rel="stylesheet"]')['href']
abort 'resume stylesheet not served' unless sheet == '/assets/resume.css' && File.file?(File.join(File.dirname(ARGV.first), sheet))
puts 'Stylesheet OK'

require 'json'
url = 'https://securespider.github.io/'
abort 'missing canonical' unless page.css('link[rel=canonical]').map { |e| e['href'] } == [url]
profiles = page.css('head script[type="application/ld+json"]').map { |s| JSON.parse(s.text) }
profile = profiles.find { |p| p['@type'] == 'ProfilePage' }
abort 'invalid profile' unless profile && profile['url'] == url && profile.dig('mainEntity', '@type') == 'Person'
person = profile['mainEntity']
abort 'profile mismatch' unless person['name'] == page.at_css('h1').text && person['jobTitle'] == page.at_css('.role').text && person['sameAs'] == page.css('header nav a[href^="https"]').map { |a| a['href'] }
abort 'missing search summary' unless page.at_css('meta[name=description]')['content'].include?('computer vision')
puts 'Profile OK'

pdf = page.at_css('nav a[download]')
abort 'missing PDF download' unless pdf && pdf['href'] == '/assets/Vincent-Pang.pdf' && File.binread(File.join(File.dirname(ARGV.first), pdf['href']), 5) == '%PDF-'
