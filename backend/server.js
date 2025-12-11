// server.js

// Charger les variables d'environnement depuis .env
require('dotenv').config();

// Importer les packages nécessaires
const express = require('express');
const cors = require('cors');
const bodyParser = require('body-parser');
const mongoose = require('mongoose');

// Importer les routes d'authentification
const authRoutes = require('./routes/auth');

// Créer l'application Express
const app = express();

// --- Middlewares ---
app.use(cors());             // Permet les requêtes depuis Flutter
app.use(bodyParser.json());  // Pour parser le JSON des requêtes

// --- Routes ---
app.use('/api/auth', authRoutes);

// --- Connexion à MongoDB ---
const mongoURI = process.env.MONGO_URI;

if (!mongoURI) {
  console.error('❌ Erreur : MONGO_URI non défini dans le fichier .env');
  process.exit(1);
}

// Avec Mongoose 7+, pas besoin de useNewUrlParser ni useUnifiedTopology
mongoose.connect(mongoURI)
  .then(() => console.log('MongoDB connected ✅'))
  .catch(err => console.error('MongoDB connection error:', err));

// --- Lancer le serveur ---
const PORT = process.env.PORT || 5000;
app.listen(PORT, () => console.log(`Server running on port ${PORT} 🚀`));
