class ArticlesController < ApplicationController
  before_action :authenticate_user!, except: [:index, :show]
  load_and_authorize_resource

  def index
    # 1. Cargamos la consulta base
    @articles = Article.includes(:user).published.recent

    # 2. Si hay una búsqueda, filtramos
    if params[:query].present?
      @articles = @articles.search_by_title(params[:query])
    end

    # 3. Al final, paginamos los resultados
    @articles = @articles.page(params[:page]).per(5)
  end

  def show
  end

  def new
  end

  def create
    @article = current_user.articles.new(article_params)

    if @article.save
      redirect_to @article, notice: 'Artículo creado exitosamente.'
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @article.update(article_params)
      redirect_to @article, notice: 'Artículo actualizado exitosamente.'
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @article.destroy
    redirect_to articles_url, notice: 'Artículo eliminado exitosamente.'
  end

  private

  def article_params
    params.require(:article).permit(:title, :content)
  end

  def article_params
    params.require(:article).permit(:title, :content, :published, :image, :tag_list)
  end
end