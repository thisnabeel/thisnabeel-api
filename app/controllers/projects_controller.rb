class ProjectsController < ApplicationController
  before_action :set_project, only: %i[ show update destroy ]

  # GET /projects
  def index
    @projects = Project.all

    render json: @projects
  end

  # GET /projects/:id or /projects/:title
  def show
    render json: @project
  end

  # POST /projects
  def create
    @project = Project.new(project_params)

    if @project.save
      render json: @project, status: :created, location: @project
    else
      render json: @project.errors, status: :unprocessable_entity
    end
  end

  # PATCH/PUT /projects/1
  def update
    if @project.update(project_params)
      render json: @project
    else
      render json: @project.errors, status: :unprocessable_entity
    end
  end

  # DELETE /projects/1
  def destroy
    @project.destroy!
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_project
      id_or_title = params[:id]
      
      # First try to find by title (case insensitive)
      # Convert kebab-case to title case and search
      search_title = id_or_title.gsub('-', ' ').titleize
      @project = Project.where("LOWER(title) = ?", search_title.downcase).first
      
      # If not found by title, try to find by ID
      if @project.nil?
        @project = Project.find_by(id: id_or_title)
      end
      
      # If still not found, raise RecordNotFound
      if @project.nil?
        raise ActiveRecord::RecordNotFound, "Couldn't find Project with 'id'=#{id_or_title}"
      end
    end

    # Only allow a list of trusted parameters through.
    def project_params
      params.expect(project: [ :title, :position, :summary, :body ])
    end
end