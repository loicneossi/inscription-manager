Rails.application.routes.draw do
  # Définir la page d'accueil
  root 'dashboard#index'
  
  # Créer toutes les routes pour les étudiants (CRUD complet)
  resources :etudiants
  resources :salles do
    member do
      post 'ajouter_etudiant'     # Ajouter un étudiant à la salle
      delete 'retirer_etudiant/:etudiant_id', action: :retirer_etudiant, as: 'retirer_etudiant'
    end
  end
end
