class Ability
  include CanCan::Ability

  def initialize(user)
    # Cualquier usuario (incluso no logueado) puede leer artículos
    user ||= User.new
    can :read, Article

    return unless user.persisted? # Si no ha iniciado sesión, termina aquí

    if user.admin?
      can :manage, :all # Admin hace TODO
    elsif user.moderator?
      can :read, :dashboard
      can :read, Article
      can :create, Article
      can :update, Article # Mod puede editar cualquier artículo
      can :destroy, Article, user_id: user.id # Solo borra sus propios artículos
      can :manage, User, id: user.id # Gestiona su propia cuenta
    elsif user.user?
      can :read, :dashboard
      can :read, Article
      can :create, Article
      can :update, Article, user_id: user.id # Solo edita sus propios artículos
      can :destroy, Article, user_id: user.id # Solo borra sus propios artículos
      can :manage, User, id: user.id # Gestiona su propia cuenta
    end
  end
end