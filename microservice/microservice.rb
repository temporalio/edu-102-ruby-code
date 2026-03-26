# frozen_string_literal: true

require 'sinatra'
require 'json'

# Configure the server to listen on all interfaces on port 9999
set :bind, '0.0.0.0'
set :port, 9999

# Define translations
TRANSLATIONS = {
  'de' => { 'hello' => 'hallo', 'goodbye' => 'auf wiedersehen', 'thanks' => 'danke schön' },
  'es' => { 'hello' => 'hola', 'goodbye' => 'adiós', 'thanks' => 'gracias' },
  'fr' => { 'hello' => 'bonjour', 'goodbye' => 'au revoir', 'thanks' => 'merci' },
  'lv' => { 'hello' => 'sveiks', 'goodbye' => 'ardievu', 'thanks' => 'paldies' },
  'mi' => { 'hello' => 'kia ora', 'goodbye' => 'poroporoaki', 'thanks' => 'whakawhetai koe' },
  'sk' => { 'hello' => 'ahoj', 'goodbye' => 'zbohom', 'thanks' => 'ďakujem' },
  'tr' => { 'hello' => 'merhaba', 'goodbye' => 'güle güle', 'thanks' => 'teşekkür ederim' },
  'zu' => { 'hello' => 'hamba kahle', 'goodbye' => 'sawubona', 'thanks' => 'ngiyabonga' }
}.freeze

# Translation endpoint
get '/translate' do
  content_type :json

  term = params['term']
  lang = params['lang']

  unless term
    status 500
    return { 'error' => "Missing required 'term' parameter" }.to_json
  end

  unless lang
    status 500
    return { 'error' => "Missing required 'lang' parameter" }.to_json
  end

  unless TRANSLATIONS.key?(lang)
    status 500
    return { 'error' => "Invalid language code '#{lang}'" }.to_json
  end

  unless TRANSLATIONS[lang].key?(term)
    status 500
    return { 'error' => "Invalid translation term '#{term}'" }.to_json
  end

  translation = TRANSLATIONS[lang][term]
  capitalized_translation = translation.capitalize

  puts "#{term} translated to #{lang} with result #{translation}"

  { 'translation' => capitalized_translation }.to_json
end
