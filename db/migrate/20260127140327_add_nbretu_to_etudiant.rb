class AddNbretuToEtudiant < ActiveRecord::Migration[8.1]
  def change
    add_column :etudiants, :nbretu, :integer
  end
end
