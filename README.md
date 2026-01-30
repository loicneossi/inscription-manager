# README

# 🎓 Gestion des Étudiants

Application web de gestion des étudiants, salles et filières développée avec Ruby on Rails.

## 📋 Fonctionnalités

- ✅ **Gestion des Étudiants** : Créer, modifier, supprimer et consulter les étudiants
- ✅ **Gestion des Salles** : Créer et gérer les salles de classe
- ✅ **Gestion des Filières** : Organiser les filières d'études
- ✅ **Assignation automatique** : Assigner des étudiants aux salles avec mise à jour automatique des compteurs
- ✅ **Dashboard** : Tableau de bord avec statistiques en temps réel
- ✅ **Interface moderne** : Design responsive avec animations

## 🛠️ Technologies Utilisées

- **Backend** : Ruby on Rails 7.1.2
- **Base de données** : PostgreSQL
- **Frontend** : HTML5, CSS3, ERB
- **JavaScript** : Turbo (Hotwire)
- **Serveur** : Puma

## 🚀 Installation

### Prérequis

- Ruby 3.2.2
- Rails 7.1.2
- PostgreSQL
- Git

### Étapes d'installation

1. **Cloner le repository**
```bash
git clone https://github.com/VOTRE-USERNAME/gestion-etudiants.git
cd gestion-etudiants
```

2. **Installer les dépendances**
```bash
bundle install
```

3. **Configurer la base de données**

Modifiez `config/database.yml` avec vos identifiants PostgreSQL, puis :
```bash
rails db:create
rails db:migrate
rails db:seed
```

4. **Lancer le serveur**
```bash
rails server
```

5. **Accéder à l'application**

Ouvrez votre navigateur : `http://localhost:3000`

## 📊 Structure du Projet
```
app/
├── controllers/    # Logique métier
├── models/        # Modèles de données
├── views/         # Pages HTML (ERB)
└── assets/        # CSS et JavaScript

config/
├── routes.rb      # Définition des URLs
└── database.yml   # Configuration BDD

db/
├── migrate/       # Migrations de la base de données
└── seeds.rb       # Données de test
```

## 💡 Utilisation

### Dashboard
- Consultez les statistiques générales
- Accédez rapidement aux différentes sections

### Gestion des Étudiants
- Ajoutez un nouvel étudiant
- Modifiez les informations
- Assignez-le à une salle et une filière

### Gestion des Salles
- Créez des salles de classe
- Visualisez les étudiants par salle
- Gérez l'occupation des salles

### Gestion des Filières
- Organisez les filières d'études
- Consultez les étudiants par filière

## 🤝 Contribution

Les contributions sont les bienvenues ! Pour contribuer :

1. Fork le projet
2. Créez votre branche (`git checkout -b feature/NouvelleFonctionnalite`)
3. Committez vos changements (`git commit -m 'feat: Ajouter une nouvelle fonctionnalité'`)
4. Poussez vers la branche (`git push origin feature/NouvelleFonctionnalite`)
5. Ouvrez une Pull Request

## 📝 Licence

Ce projet est sous licence MIT.

## 👤 Auteur

**Votre Nom**
- GitHub: [@VOTRE-USERNAME](https://github.com/VOTRE-USERNAME)
- Email: votre.email@example.com

## 🙏 Remerciements

- Anthropic Claude pour l'assistance au développement
- La communauté Ruby on Rails
- Tous les contributeurs du projet