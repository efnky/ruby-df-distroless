require "webrick"

port = (ENV["PORT"] || 3000).to_i
server = WEBrick::HTTPServer.new(Port: port, BindAddress: "0.0.0.0")

server.mount_proc "/" do |req, res|
  res.content_type = "text/plain"
  res.body = req.path == "/up" ? "ok\n" : "ruby-df-distroless up\n"
end

trap("INT") { server.shutdown }
trap("TERM") { server.shutdown }
server.start
