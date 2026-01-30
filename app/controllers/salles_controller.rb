class SallesController < ApplicationController
  before_action :set_salle, only: [:show, :edit, :update, :destroy,:ajouter_etudiant, :retirer_etudiant]

  # GET /salles - Afficher la liste de toutes les salles
  def index
    @salles = Salle.all.order(created_at: :desc)
  end

  # GET /salles/:id - Afficher une salle spécifique
  def show
    @etudiants = @salle.etudiants.order(:nom, :prenom)
  end

  # GET /salles/new - Afficher le formulaire de création
  def new
    @salle = Salle.new
  end

  # POST /salles - Créer une nouvelle salle
  def create
    @salle = Salle.new(salle_params)

    if @salle.save
      redirect_to @salle, notice: 'Salle créée avec succès.'
    else
      render :new, status: :unprocessable_entity
    end
  end

  # GET /salles/:id/edit - Afficher le formulaire de modification
  def edit
  end

  # PATCH/PUT /salles/:id - Mettre à jour une salle
  def update
    if @salle.update(salle_params)
      redirect_to @salle, notice: 'Salle modifiée avec succès.'
    else
      render :edit, status: :unprocessable_entity
    end
  end

  # DELETE /salles/:id - Supprimer une salle
  def destroy
    if @salle.etudiants.any?
      redirect_to salles_url, alert: 'Impossible de supprimer : des étudiants sont dans cette salle.'
    else
      @salle.destroy
      redirect_to salles_url, notice: 'Salle supprimée avec succès.'
    end
  end

    def ajouter_etudiant
    etudiant = Etudiant.find(params[:etudiant_id])
    
    if etudiant.salle_id == @salle.id
      redirect_to @salle, alert: "Cet étudiant est déjà dans cette salle."
    else
      etudiant.update(salle_id: @salle.id)
      redirect_to @salle, notice: "#{etudiant.prenom} #{etudiant.nom} a été ajouté à la salle."
    end
  rescue ActiveRecord::RecordNotFound
    redirect_to @salle, alert: "Étudiant introuvable."
  end

  # DELETE /salles/:id/retirer_etudiant/:etudiant_id
  def retirer_etudiant
    etudiant = Etudiant.find(params[:etudiant_id])
    
    if etudiant.salle_id != @salle.id
      redirect_to @salle, alert: "Cet étudiant n'est pas dans cette salle."
    else
      etudiant.update(salle_id: nil)
      redirect_to @salle, notice: "#{etudiant.prenom} #{etudiant.nom} a été retiré de la salle."
    end
  rescue ActiveRecord::RecordNotFound
    redirect_to @salle, alert: "Étudiant introuvable."
  end

  private
    def set_salle
      @salle = Salle.find(params[:id])
    end

    def salle_params
      params.require(:salle).permit(:nom_salle, :serie)
    end
end
