class Etudiant < ApplicationRecord
  validates :nom, presence: true, length: { minimum: 2 }
  validates :prenom, presence: true, length: { minimum: 2 }
  validates :email, presence: true, uniqueness: true, format: { with: URI::MailTo::EMAIL_REGEXP }
  validates :date_naissance, presence: true
  validates :filiere, presence: true
  belongs_to :salle, optional: true

  after_save :update_salle_counter
  after_destroy :update_salle_counter
  before_update :update_old_salle_counter, if: :salle_id_changed?

  private

  def update_salle_counter
    salle&.update_nombre_etudiants
  end

  def update_old_salle_counter
    old_salle = Salle.find_by(id: salle_id_was)
    old_salle&.update_nombre_etudiants
  end
end
