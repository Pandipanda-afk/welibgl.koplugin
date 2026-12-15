# Welib.gl pour KOReader

## Installation
1. Décompresser l'archive.
2. Copier le dossier `welibgl.koplugin` dans le dossier `plugins` de KOReader.
3. Redémarrer KOReader.
4. Ouvrir **Plus > Welib.gl**, puis **Paramètres**.
5. Vérifier l'URL de l'API et le token. Utiliser ensuite **Tester la connexion**.

## Fonctions incluses
- Entrée dans le menu natif de KOReader.
- Catalogue et recherche.
- Détails d'un livre.
- Téléchargement EPUB et PDF si l'API renvoie une URL.
- Sauvegarde locale de l'URL et du token.

## Limite importante
Les routes API `/api/v1/books`, `/api/v1/search`, `/api/v1/user/library`,
`/api/v1/books/{id}` et `/api/v1/books/{id}/download` proviennent du code initial
et n'ont pas été confirmées avec une documentation officielle Welib.gl.
Le plugin peut être installé et chargé, mais les fonctions distantes ne peuvent
pas être garanties tant que ces routes et le schéma JSON ne sont pas vérifiés.

Le téléchargement récupère la réponse en mémoire avant de l'écrire sur disque ;
les fichiers très volumineux peuvent dépasser la mémoire disponible de la liseuse.
