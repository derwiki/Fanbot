# Stub CommentSummaryService for testing to avoid real API calls
class CommentSummaryService
  def summarize(post, comments)
    comment_count = comments.count
    agents = comments.map { |c| c.agent.name }.join(", ")
    "Summary: Test summary of #{comment_count} comments from #{agents}. Overall sentiment: mixed with thoughtful perspectives."
  end
end