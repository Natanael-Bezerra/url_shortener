class LinksController < ApplicationController
  before_action :set_link, only: [:show, :edit, :update, :destroy]
  before_action :authorize_user, only: [:show, :edit, :update, :destroy]

  def index
    @links = current_user.links
    @link = Link.new
  end

  def show
  end

  def new
    @link = current_user.links.new
  end

  def edit
  end

  def create
    @link = current_user.links.new(link_params)

    if @link.save
      redirect_to links_url, notice: "Link foi criado com sucesso."
    else
      @links = current_user.links
      render :index, status: :unprocessable_entity
    end
  end

  def update
    if @link.update(link_params)
      redirect_to @link, notice: "Link foi atualizado com sucesso."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @link.destroy
    redirect_to links_url, notice: "Link foi removido com sucesso."
  end

  private
  
  def set_link
    @link = Link.find(params[:id])
  end

  def authorize_user
    unless @link.user == current_user
      redirect_to links_path, alert: "Você não tem permissão para acessar este link"
    end
  end

  def link_params
    params.require(:link).permit(:original_url)
  end
end