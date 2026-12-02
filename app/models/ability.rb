# frozen_string_literal: true

class Ability
  include CanCan::Ability

  def initialize(user)
    can [:use, :create_user], Invite

    return unless user.present?
    can :manage, [Project, Swatch, Fill, Color], user: user

    # can :manage, [Project, Swatch], accessee: user

    # https://github.com/coorasse/cancancan/blob/develop/docs/define_abilities_with_blocks.md

    can :manage, Project do |project|
      ids = project.accessees.collect { |a| a.accessee_id }
      puts "======"
      puts project.accessees.to_json
      puts ids
      puts "======"
      ids.include?(user.id)
    end

    can :update, Invite, inviter: user
    
    return unless user.present? && user.admin?
    can :manage, [Project, Swatch, Fill, Color, Subscription, Invite]

    # Define abilities for the user here. For example:
    #
    #   return unless user.present?
    #   can :read, :all
    #   return unless user.admin?
    #   can :manage, :all
    #
    # The first argument to `can` is the action you are giving the user
    # permission to do.
    # If you pass :manage it will apply to every action. Other common actions
    # here are :read, :create, :update and :destroy.
    #
    # The second argument is the resource the user can perform the action on.
    # If you pass :all it will apply to every resource. Otherwise pass a Ruby
    # class of the resource.
    #
    # The third argument is an optional hash of conditions to further filter the
    # objects.
    # For example, here the user can only update published articles.
    #
    #   can :update, Article, published: true
    #
    # See the wiki for details:
    # https://github.com/CanCanCommunity/cancancan/blob/develop/docs/define_check_abilities.md
  end
end
