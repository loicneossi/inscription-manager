class DashboardController < ApplicationController
  def index
    # Statistiques générales
    @total_etudiants = Etudiant.count
    @total_salles = Salle.count
    @etudiants_sans_salle = Etudiant.where(salle_id: nil).count
    
    # Données récentes
    @derniers_etudiants = Etudiant.order(created_at: :desc).limit(5)
    @salles_populaires = Salle.order(nbre_etu: :desc).limit(5)  
  end
end