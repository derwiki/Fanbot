class PostsController < ApplicationController
  before_action :set_post, only: [:show]
  
  def index
    @posts = Post.includes(:user).order(created_at: :desc)
  end

  def show
    @comments = @post.comments.includes(:agent).order(created_at: :asc)
  end

  def new
    @post = current_user.posts.build
  end

  def create
    @post = current_user.posts.build(post_params)
    
    if @post.save
      redirect_to @post, notice: "Post created successfully! Agents are thinking..."
    else
      render :new, status: :unprocessable_entity
    end
  end
  
  def summarize
    @post = Post.find(params[:id])
    @comments = @post.comments.includes(:agent)
    
    if @comments.any?
      summary_service = CommentSummaryService.new
      @summary = summary_service.summarize(@post, @comments)
      
      respond_to do |format|
        format.html { redirect_to @post, notice: @summary }
        format.json { render json: { summary: @summary } }
      end
    else
      redirect_to @post, alert: "No comments to summarize yet."
    end
  end
  
  private
  
  def set_post
    @post = Post.find(params[:id])
  end
  
  def post_params
    params.require(:post).permit(:body)
  end
end
