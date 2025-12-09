class ApplicationController < ActionController::Base
  # Si el usuario no tiene permiso, lo mandamos al inicio con una alerta
  rescue_from CanCan::AccessDenied do |exception|
    redirect_to root_url, alert: exception.message
  end

  # Helper para usar habilidades en las vistas
  def current_ability
    @current_ability ||= Ability.new(current_user)
  end
end