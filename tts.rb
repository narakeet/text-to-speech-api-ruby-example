require 'net/http'
require 'uri'

def text_to_speech(http, api_key, voice, text, output_path)
  uri = URI("https://api.narakeet.com/text-to-speech/mp3?voice=#{voice}")

  request = Net::HTTP::Post.new(uri)
  request['Accept'] = 'application/octet-stream'
  request['Content-Type'] = 'text/plain'
  request['x-api-key'] = api_key
  request.body = text

  response = http.request(request)

  if response.code != '200'
    abort "API error #{response.code}: #{response.body}"
  end

  File.binwrite(output_path, response.body)
end

api_key = ENV['NARAKEET_API_KEY'] || ''
if api_key.empty?
  puts 'Please set NARAKEET_API_KEY environment variable'
  exit 1
end

uri = URI('https://api.narakeet.com')
http = Net::HTTP.new(uri.host, uri.port)
http.use_ssl = true
http.open_timeout = 30
http.read_timeout = 30

text_to_speech(http, api_key, 'hannah', 'Hi there from Ruby', 'output.mp3')

puts 'File saved at: output.mp3'
