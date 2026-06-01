require 'httparty'

def make_request_and_return_last_id(request_url)
  response = HTTParty.get(request_url)
  dms = response["response"]["direct_messages"]
  if dms.empty? then
    return ""
  else 
    ## get last message and get it's id 
    dms.each { |dm| log(dm) }
    return dms.last["id"]
  end
end

def log(dm)
  File.write("log.txt", "#{dm}\n", mode: "a")
end

base_url = "https://api.groupme.com/v3"
endpoint = "direct_messages"
token = "required-input"
other_user_id = "required-input"
before_id = ""
# for i in 0..100
begin
  request = "#{base_url}/#{endpoint}?token=#{token}&other_user_id=#{other_user_id}"
  if !before_id.empty? then
    request = "#{request}&before_id=#{before_id}"    
  end
  before_id = make_request_and_return_last_id(request)
end until before_id.empty?
# end
