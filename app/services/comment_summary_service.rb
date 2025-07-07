class CommentSummaryService
  def initialize
    @client = OpenAI::Client.new(access_token: ENV["OPENAI_API_KEY"])
  end
  
  def summarize(post, comments)
    # Prepare the comments data with agent names
    comments_text = comments.map do |comment|
      "#{comment.agent.name}: #{comment.body}"
    end.join("\n\n")
    
    prompt = build_summary_prompt(post.body, comments_text)
    
    response = @client.chat(
      parameters: {
        model: "gpt-4",
        messages: [
          {
            role: "system",
            content: "You are an expert at analyzing group responses and identifying patterns, themes, and overall sentiment. Provide concise, insightful summaries."
          },
          {
            role: "user",
            content: prompt
          }
        ],
        temperature: 0.7,
        max_tokens: 300
      }
    )
    
    summary = response.dig("choices", 0, "message", "content")&.strip || "Unable to generate summary"
    "Summary: #{summary}"
  rescue => e
    Rails.logger.error "Summary generation error: #{e.message}"
    "Summary: Unable to generate summary at this time."
  end
  
  private
  
  def build_summary_prompt(post_body, comments_text)
    <<~PROMPT
      Analyze these responses to the following journal entry and provide a brief summary of:
      1. The overall sentiment/mood of the responses
      2. Key themes or patterns in what people focused on
      3. Any notable differences in perspective
      4. The general consensus (if any)
      
      Keep it concise - 3-4 sentences max.
      
      ORIGINAL POST:
      #{post_body}
      
      RESPONSES:
      #{comments_text}
    PROMPT
  end
end