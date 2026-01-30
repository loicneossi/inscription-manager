class ChangeSalleIdToOptionalInEtudiants < ActiveRecord::Migration[8.1]
  def change
    change_column_null :etudiants, :salle_id, true
  end
end
