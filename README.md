Le système développé est un smart contract Ethereum simple, déployé sur une blockchain locale à l’aide de Ganache. Son objectif principal est de stocker et afficher un nom de type “Hello”, tout en permettant à l’utilisateur de le modifier.

1. Mise en marche du système

L’utilisation du système commence par le lancement de la blockchain locale via Ganache.
Ganache simule un réseau Ethereum 

2. Déploiement du smart contract

Une fois la blockchain locale active, le smart contract est déployé sur le réseau Ganache.

3. Fonctionnement du smart contract

Le smart contract contient :

une valeur initiale (un nom par défaut),

une fonction de lecture, accessible publiquement,

une fonction permettant de modifier le nom.

Utilisation normale :

L’utilisateur lit la valeur initiale stockée dans le contrat.

L’utilisateur modifie le nom.

La nouvelle valeur est enregistrée sur la blockchain.

Toute lecture ultérieure affiche la valeur mise à jour.



Technologies utilisées
Côté Frontend

L’interface utilisateur a été développée à l’aide de Flutter, un framework multiplateforme permettant de créer des applications performantes à partir d’une base de code unique.
La gestion de l’état de l’application est assurée par Provider, facilitant la synchronisation entre l’interface et les données issues de la blockchain.
La communication avec le réseau Ethereum est réalisée grâce à la bibliothèque web3dart (v2.3.5), qui permet d’interagir avec les smart contracts.
Les bibliothèques http et web_socket_channel sont utilisées respectivement pour l’envoi de requêtes HTTP et la communication en temps réel via WebSocket.

Côté Blockchain

Le smart contract est écrit en Solidity (v0.8.21), langage dédié au développement de contrats intelligents sur Ethereum.
Le framework Truffle est utilisé pour la compilation, le déploiement et le test du smart contract.
Ganache fournit une blockchain locale simulant le réseau Ethereum, permettant de tester le contrat dans un environnement contrôlé.

Prérequis

Avant d’utiliser le système, il est nécessaire de disposer des outils suivants :

Flutter SDK (version comprise entre 2.17.0 et 4.0.0)

Node.js (version 14 ou supérieure)

Truffle installé globalement via npm

Ganache pour l’exécution d’une blockchain locale

Installation et démarrage du système

La première étape consiste à cloner le projet depuis le dépôt GitHub et à accéder au répertoire du projet.
Ensuite, les dépendances Flutter doivent être installées afin de préparer l’environnement d’exécution.

Ganache doit être lancé sur le port 7545, soit via son interface graphique en créant un nouveau workspace, soit via la ligne de commande.
Lors du démarrage de Ganache, il est important de noter l’adresse du premier compte ainsi que sa clé privée, qui seront utilisées pour signer les transactions.

La clé privée du compte Ganache est ensuite configurée dans l’application Flutter afin d’autoriser l’interaction avec la blockchain.

Le smart contract est alors compilé et déployé sur le réseau local à l’aide de Truffle.
Après le déploiement, l’adresse du contrat doit être vérifiée afin de s’assurer qu’elle correspond bien au réseau local de Ganache (network_id 5777).

Enfin, l’application Flutter peut être lancée sur la plateforme souhaitée (desktop, web ou mobile).

Utilisation de l’application

Au démarrage, l’application affiche la valeur par défaut stockée dans le smart contract.
L’utilisateur peut saisir un nouveau nom dans le champ prévu à cet effet, puis valider l’action.
Cette opération déclenche une transaction Ethereum, enregistrée sur la blockchain locale.
Une fois la transaction confirmée, la nouvelle valeur est automatiquement affichée dans l’interface.

Détails techniques

Le smart contract repose sur une variable publique contenant le nom, initialisée lors du déploiement.
Une fonction permet de modifier cette valeur, chaque modification étant enregistrée de manière immuable sur la blockchain.

La configuration réseau repose sur une communication RPC et WebSocket avec Ganache, en utilisant l’identifiant réseau par défaut.
La version de l’EVM est définie pour garantir la compatibilité avec l’environnement Ganache.