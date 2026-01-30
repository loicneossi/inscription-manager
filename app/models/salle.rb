class Salle < ApplicationRecord
    validates :nom_salle, presence: true, length: { minimum: 2 }
    validates :serie, presence: true, length: { minimum: 2 }
    has_many :etudiants
    after_save :update_nombre_etudiants
    after_destroy :update_nombre_etudiants

    def update_nombre_etudiants
        update_column(:nbretu, etudiants.count)
    end

    def nom_complet
        "#{nom_salle} (#{serie}) - #{nbretu || 0}/#{capacite || '∞'} étudiants"
    end

    def a_de_la_place?
        return true if capacite.nil?
        nbretu < capacite
    end
end
