class Project < ApplicationRecord
  belongs_to :owner, class_name: "User"
  has_many :project_members
  has_many :users, through: :project_members
  has_many :bugs
end
