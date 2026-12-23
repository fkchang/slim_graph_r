# Exercise the same public bridge protocol on both StreamWeaver releases.
module LiveCanvas
  def self.push(source, session_name:)
    bridge = StreamWeaver::Canvas::Bridge.new
    bridge.handle_claude_message(type: 'create', name: session_name)
    response = bridge.handle_claude_message(type: 'push', name: session_name, dsl: source)
    raise "Live render failed: #{response.inspect}" unless response[:type] == 'push_ok'
    bridge.get_session(session_name)
  end
end
