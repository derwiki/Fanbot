class CommentGeneratorJob < ApplicationJob
  queue_as :default

  def perform(post, agent)
    # Use the OpenAI service to generate a comment
    ai_service = OpenaiService.new
    
    response = ai_service.generate_comment(
      post_body: post.body,
      agent_persona: agent.persona_prompt,
      agent_style: agent.style_notes
    )
    
    # Create the comment with the AI response
    comment = post.comments.create!(
      agent: agent,
      body: response
    )
    
    # The comment will automatically broadcast via Turbo Streams
    # due to the broadcasts_to :post in the Comment model
  rescue => e
    Rails.logger.error "Failed to generate comment for agent #{agent.name}: #{e.message}"
    # Could implement retry logic or error tracking here
  end
end
