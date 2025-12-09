class Api::V1::ArticlesController < ApplicationController
  # Saltamos la seguridad CSRF porque las APIs usan Tokens, no cookies
  skip_before_action :verify_authenticity_token
  
  # Como es una API pública de lectura, no pedimos login obligatorio por ahora
  # before_action :authenticate_user! 

  def index
    @articles = Article.published.recent
    
    # Renderizamos JSON (texto plano con datos)
    render json: @articles.as_json(
      only: [:id, :title, :content, :created_at],
      include: { 
        user: { only: [:email, :role] },
        tags: { only: [:name] }
      }
    )
  end

  def show
    @article = Article.find(params[:id])
    render json: @article.as_json(
      include: { 
        user: { only: [:email] },
        comments: { only: [:body, :created_at] } 
      }
    )
  end
end