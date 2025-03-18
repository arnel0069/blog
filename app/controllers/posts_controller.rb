class PostsController < ApplicationController
    before_action :set_post, only: [:show, :edit, :update, :destroy]
  
    # List all posts
    def index
        @posts = Post.all
        respond_to do |format|
          format.html  # Ensure Rails renders HTML format
          format.json { render json: @posts }  # Optional: Allow JSON responses
        end
      end
      
  
    # Show a single post
    def show
        @post = Post.find(params[:id])
    end
      
  
    # Show the form to create a new post
    def new
      @post = Post.new
    end
  
    # Create a new post
    def create
      @post = Post.new(post_params)
      if @post.save
        redirect_to @post, notice: "Post was successfully created."
      else
        render :new
      end
    end
  
    # Edit an existing post
    def edit
    end
  
    # Update an existing post
    def update
      if @post.update(post_params)
        redirect_to @post, notice: "Post was successfully updated."
      else
        render :edit
      end
    end
  
    # Delete a post
    def destroy
      @post.destroy
      redirect_to posts_path, notice: "Post was successfully deleted."
    end
  
    private
  
    # Find the post before actions
    def set_post
      @post = Post.find(params[:id])
    end
  
    # Strong parameters for security
    def post_params
      params.require(:post).permit(:title, :content)
    end
  end
  