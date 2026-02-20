class User < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable
  enum role: { admin: 0, manager: 1, developer: 2, qa: 3 }

  has_many :owned_projects, class_name: "Project", foreign_key: "owner_id"
  has_many :project_members
  has_many :projects, through: :project_members
  has_many :reported_bugs, class_name: "Bug", foreign_key: "reporter_id"
  has_many :assigned_bugs, class_name: "Bug", foreign_key: "assignee_id"
  has_many :comments
end
