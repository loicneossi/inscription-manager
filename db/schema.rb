# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[8.1].define(version: 2026_01_27_140733) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"

  create_table "etudiants", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.date "date_naissance"
    t.string "email"
    t.string "filiere"
    t.integer "nbretu"
    t.string "nom"
    t.string "numero_telephone"
    t.string "prenom"
    t.bigint "salle_id"
    t.datetime "updated_at", null: false
    t.index ["salle_id"], name: "index_etudiants_on_salle_id"
  end

  create_table "salles", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.integer "nbretu"
    t.string "nom_salle"
    t.string "serie"
    t.datetime "updated_at", null: false
  end

  add_foreign_key "etudiants", "salles"
end
