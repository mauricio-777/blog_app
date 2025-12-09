class DashboardController < ApplicationController
  before_action :authenticate_user!

  def index
    # Verificamos si el usuario tiene permiso para ver el dashboard
    authorize! :read, :dashboard

    # Cargamos datos para la vista
    @user_articles = current_user.articles.recent
    @total_articles = Article.count
    @total_users = User.count

    # Si es admin, mostramos los usuarios más recientes
    if current_user.admin?
      @recent_users = User.order(created_at: :desc).limit(5)
    end
  end
end