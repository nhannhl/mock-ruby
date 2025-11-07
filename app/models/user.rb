class User < ApplicationRecord
  belongs_to :team, optional: true
  has_one_attached :avatar
  
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable
  
  enum :role, { user: "user", admin: "admin", super_admin: "super_admin" }, default: "user"

  def admin_or_super?
    admin? || super_admin?
  end
end
