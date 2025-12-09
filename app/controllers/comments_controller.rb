class CommentsController < ApplicationController
  before_action :authenticate_user!

  def create
    @article = Article.find(params[:article_id])
    @comment = @article.comments.new(comment_params)
    @comment.user = current_user

    if @comment.save
      redirect_to @article, notice: 'Comentario agregado exitosamente.'
    else
      redirect_to @article, alert: 'No se pudo agregar el comentario (no puede estar vacío).'
    end
  end

  def destroy
    @article = Article.find(params[:article_id])
    @comment = @article.comments.find(params[:id])
    
    # Verificación simple: solo el dueño del comentario o un admin puede borrarlo
    if current_user == @comment.user || current_user.admin?
      @comment.destroy
      redirect_to @article, notice: 'Comentario eliminado.'
    else
      redirect_to @article, alert: 'No tienes permiso para borrar este comentario.'
    end
  end

  private

  def comment_params
    params.require(:comment).permit(:body)
  end
end