require "sinatra"
require "json"

set :bind, "0.0.0.0"
set :port, Integer(ENV.fetch("PORT", "8080"))

get "/health" do
  content_type :json
  { status: "ok", runtime: "ruby-sinatra" }.to_json
end

get "/" do
  content_type :json
  { message: "Hello from Ruby on Scalix Run" }.to_json
end
