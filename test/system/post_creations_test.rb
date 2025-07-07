require "application_system_test_case"

class PostCreationsTest < ApplicationSystemTestCase
  include ActiveJob::TestHelper
  
  setup do
    # Ensure we have agents in the database
    10.times do |i|
      Agent.find_or_create_by!(name: "TestAgent#{i}") do |agent|
        agent.persona_prompt = "Test persona #{i}"
        agent.style_notes = "Test style #{i}"
        agent.version_id = 1
      end
    end
  end
  
  test "creating a post triggers comment generation from all agents" do
    # Visit the posts page
    visit posts_url
    
    # Click new entry link
    click_on "New Entry"
    
    # Fill in the form
    fill_in "What's on your mind?", with: "This is my test journal entry for the system test."
    
    # Submit the form
    click_on "Create Entry"
    
    # We should be redirected to the post show page
    assert_selector "h2", text: "Agent Comments"
    assert_text "This is my test journal entry for the system test."
    
    # Verify that jobs were enqueued
    assert_enqueued_jobs 10, only: CommentGeneratorJob
    
    # Perform all enqueued jobs synchronously for testing
    perform_enqueued_jobs
    
    # After jobs complete, we should see 10 comments
    assert_selector "[id^='comment_']", count: 10
    
    # Verify each agent has commented
    Agent.all.each do |agent|
      assert_selector "h3", text: agent.name
    end
  end
  
  test "comments appear via Turbo Streams without page reload" do
    post = Post.create!(
      user: User.first_or_create!(email: "test@example.com", name: "Test User"),
      body: "Test post for Turbo Streams"
    )
    
    visit post_path(post)
    
    # Initially no comments
    assert_selector "#loading-message", text: "Agents are thinking"
    
    # Create a comment manually (simulating the job)
    agent = Agent.first
    comment = post.comments.create!(
      agent: agent,
      body: "This is a test comment"
    )
    
    # The comment should appear without a page reload
    assert_selector "##{dom_id(comment)}", text: "This is a test comment"
    assert_selector "h3", text: agent.name
  end
end
