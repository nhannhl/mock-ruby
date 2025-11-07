class AddTeamAndAvatarToUsers < ActiveRecord::Migration[8.1]
  def change
    # add_reference :users, :team, null: false, foreign_key: true
    add_column :users, :avatar, :string
  end
end
