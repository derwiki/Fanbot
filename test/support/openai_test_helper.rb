# Stub OpenaiService for testing to avoid real API calls
class OpenaiService
  def generate_comment(post_body:, agent_persona:, agent_style:)
    # Return a deterministic response for testing
    "Test response for #{agent_persona.split.first}: #{post_body.first(50)}..."
  end
end