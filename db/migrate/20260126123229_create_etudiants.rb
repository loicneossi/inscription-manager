class CreateEtudiants < ActiveRecord::Migration[8.1]
  def change
    create_table :etudiants do |t|
      t.string :nom
      t.string :prenom
      t.string :email
      t.date :date_naissance
      t.string :numero_telephone
      t.string :filiere
      
      t.timestamps
    end
  end
end
