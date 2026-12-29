require "sinatra"
require "webrick"
require "webrick/https"

set :server, 'webrick'

$counter = 0

get "/" do
  $counter += 1
  erb :index, locals: { counter: $counter }
end

get "/about" do
  erb :about
end

get "/products" do
  erb :products
end

get "/products/bomg0" do
  erb :bomg0
end

get "/contact" do
  erb :contact
end
