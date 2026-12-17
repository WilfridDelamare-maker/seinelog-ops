# Découverte du module — <Prénom Nom>
 
## Escale 1 — Scripts robustes
Q1 : 
Sans set -e, le script continue son exécution malgré une erreur et peut retourner un code de succès trompeur.

Avec set -e, le script s'arrête dès l'échec de la commande de copie et retourne un code d'erreur. Pour une sauvegarde automatique lancée la nuit, cela permet de détecter le lendemain un échec plutôt que de croire que la sauvegarde a réussi.
 
## Escale 2 — Disque et journaux
Q2 : 
le disque est utilisé à 38% (overlay ligne Use%)
Q3 :
Le dossier /var/log pèse 824K. On risque d'encombrer le disque avec des fichiers de plus en plus lourds jusqu'à le remplir.

## Escale 3 — Utilisateurs et droits
Q4 :
La machine possède 23 comptes utilisateurs. La commande grep -c . /etc/passwd permet de compter les lignes non vides du fichier /etc/passwd. 

Q5 :
Le fichier /etc/passwd possède les permissions 644. Le propriétaire root peut le lire et le modifier, alors que le groupe et les autres utilisateurs peuvent uniquement le lire.

Le fichier /etc/shadow possède les permissions 640. Le propriétaire root peut le lire et le modifier, les membres du groupe shadow peuvent uniquement le lire, et les autres utilisateurs n'ont aucun droit d'accès.

Cette restriction est nécessaire pour des raisons de sécurité, car /etc/shadow contient les empreintes des mots de passe. Elle empêche les utilisateurs non autorisés de récupérer ces empreintes pour tenter de retrouver les mots de passe.
 
## Escale 4 — Planification avec cron
Q6 :
La premiere ligne execute le fichier check_disk.sh tous les jours toutes les heures à la minute zero. 
la deuxieme ligne execute le fichier rapport.sh, à 8 heures pile tous les lundi.

 
## Escale 5 — Fichiers de données avec Python
Q7 :
le fichier python a le format json avec saut de lignes, indentation.
le cat affiche tout sur une ligne.
Une erreur apparait en cas de suppression d'accolade. En l'occurence : "Expecting ',' delimiter: line 2 column 1 (char 89)"
 
## Escale 6 — Services distants (API)
Q8 :
Le script interroge l'API GitHub afin de récupérer les informations d'un utilisateur.

created_at : 2025-09-02T13:44:48Z"

public_repos : 16
 
## Escale 7 — Git
Q9 :
Le dépôt contient 6 commits.

Une entreprise versionne ses scripts afin de conserver un historique des modifications, de faciliter le travail en équipe, de retrouver l'origine d'une erreur et de pouvoir revenir à une version précédente si nécessaire.
