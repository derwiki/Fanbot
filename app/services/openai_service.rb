class OpenaiService
  def initialize
    @client = OpenAI::Client.new(access_token: ENV["OPENAI_API_KEY"])
  end
  
  def generate_comment(post_body:, agent_persona:, agent_style:)
    prompt = build_prompt(post_body, agent_persona, agent_style)
    
    response = @client.chat(
      parameters: {
        model: "gpt-4",
        messages: [
          {
            role: "system",
            content: agent_persona
          },
          {
            role: "user",
            content: "Please respond to this journal entry. Style notes: #{agent_style}\n\nJournal entry: #{post_body}"
          }
        ],
        temperature: 0.8,
        max_tokens: 200
      }
    )
    
    response.dig("choices", 0, "message", "content")&.strip || "Like"
  rescue => e
    Rails.logger.error "OpenAI API error: #{e.message}"
    # Fallback to a simple "Like" if API fails
    "Like"
  end
  
  private
  
  def build_prompt(post_body, agent_persona, agent_style)
    "#{agent_persona}\n\nStyle: #{agent_style}\n\nRespond to: #{post_body}"
  end
end