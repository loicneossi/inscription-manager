class AddNbretuToSalle < ActiveRecord::Migration[8.1]
  def change
    add_column :salles, :nbretu, :integer
  end
end
