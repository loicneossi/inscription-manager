class EtudiantsController < ApplicationController
  before_action :set_etudiant, only: [:show, :edit, :update, :destroy]

  # GET /etudiants - Afficher la liste de tous les étudiants
  def index
    @etudiants = Etudiant.all.order(created_at: :desc)
  end

  # GET /etudiants/:id - Afficher un étudiant spécifique
  def show
  end

  # GET /etudiants/new - Afficher le formulaire de création
  def new
    @etudiant = Etudiant.new
    
    # Pré-remplir la salle si on vient d'une page de salle
    if params[:salle_id].present?
      @etudiant.salle_id = params[:salle_id]
    end
    
  end

  # POST /etudiants - Créer un nouvel étudiant
  def create
    @etudiant = Etudiant.new(etudiant_params)

    if @etudiant.save
      redirect_to @etudiant, notice: 'Étudiant créé avec succès.'
    else
      render :new, status: :unprocessable_entity
    end
  end

  # GET /etudiants/:id/edit - Afficher le formulaire de modification
  def edit
  end

  # PATCH/PUT /etudiants/:id - Mettre à jour un étudiant
  def update
    if @etudiant.update(etudiant_params)
      redirect_to @etudiant, notice: 'Étudiant modifié avec succès.'
    else
      render :edit, status: :unprocessable_entity
    end
  end

  # DELETE /etudiants/:id - Supprimer un étudiant
  def destroy
    @etudiant.destroy
    redirect_to etudiants_url, notice: 'Étudiant supprimé avec succès.'
  end

  private
    # Trouver l'étudiant par son ID
    def set_etudiant
      @etudiant = Etudiant.find(params[:id])
    end

    # Autoriser seulement ces paramètres
    def etudiant_params
      params.require(:etudiant).permit(:nom, :prenom, :email, :date_naissance, :numero_telephone, :filiere)
    end
end
