class CreateSalles < ActiveRecord::Migration[8.1]
  def change
    create_table :salles do |t|
      t.string :nom_salle
      t.string :serie

      t.timestamps
    end
  end
end
