# Déterminants de l’aide familiale dans l’accompagnement des personnes en situation de dépendance
---
## Contexte de l’étude
La mise en place de la Sécurité Sociale a instauré une solidarité collective visant à garantir l’accès universel aux soins, modifiant le rôle traditionnel des acteurs de proximité dans la prise en charge de la santé et notamment celui de la famille.
Cependant, le vieillissement de la population et l’amplification des situations de dépendance révèlent les limites des dispositifs publics et réinterrogent la place de la solidarité familiale. L’aide familiale apparaît comme un facteur essentiel au maintien à domicile et au bien-être des plus vulnérables.

Dans ce contexte, cette étude vise à : 
*	Identifier les modalités de l’aide informelle familiale dans le domaine de la santé et du soutien aux personnes les plus fragiles
* Analyser les déterminants de cette aide informelle en situation de dépendance.

### Source de données et intérêt temporel :
Source : Enquête Handicaps-Incapacités-Dépendance (HID) – INSEE (2001)
>Intérêt temporel : L’année de l’enquête marque la fin du solde excédentaire de la Sécurité Sociale permettant de vérifier si la place centrale des aidants familiaux dans la prise en charge de la dépendance, telle qu'on la connaît aujourd’hui, est imputable à un retrait de la protection sociale (relation de substitution).
* Échantillon : 15 446 individus 
* Population étudiée : personnes adultes en situation de dépendance ou handicap 
* Variable d’intérêt : aide régulière dispensée par un proche aidant pour les activités de la vie quotidienne
---
## Traitement des données
Les données HID étant multi-modules, une étape d’appariement des données a été réalisée :
* Sélection des variables pertinentes (modules individuels, aides, allocations, logement, aidants)
* Restructuration des données "ménage" en base individuelle unique (via le chef du ménage/répondant principal)
* Fusion des modules via identifiant unique (numhid) 
* Construction de la base finale d’analyse 
* Appariement des individus dépendants et de leurs proches aidants

## Etapes de l'étude  
### 1. Analyse descriptive
* Typologie de l’aide (professionnelle vs informelle)
* Profil des aidants
* Modalités de l'aide familiale
* Répartition socio-économique des différentes formes d'aides
### 2. Modélisation économétrique
* Modèle : régression logistique (modèle Logit) 
* Variable dépendante : Recevoir une aide familiale (contexte de dépendance)
* Variables explicatives : 
  - caractéristiques individuelles 
  - intensité de l’incapacité 
  - structure familiale
  - contexte socio-économique familiale

## Principaux résultats descriptifs

<details>
<summary> Une aide informelle très majoritaire face à la dépendance</summary>

- 68 % de l’aide totale est informelle  

![graph](images/type_d'aide.png)

</details>

* **Une aide genrée** : 65% de l’aide est assurée par des femmes
* **Proximité affective et quotidienne** : plus de 80% des aidants assurent un soutien quotidien
 
<details>
<summary>Aide informelle conditionnée par des liens affectifs forts</summary>

-  L'aide au personnes en pertes d'autonomie est dispensée essentiellement par leurs enfants ou leur conjoint

![graph](images/lien_avec_aide.png)

</details>

<details>
<summary>Inégalités sociales</summary>

-  L’aide informelle est plus forte dans les milieux les moins favorisés.

![graph](images/aide_famille_csp.png)

</details>

* **Contraintes financières dans les milieux modestes** : le recours à l'aide professionnelle est plus élevé dans les milieux aisés.
## Résultats économétriques clés
* **Effet "fille"** : La présence d’une fille dans une famille augmente de 14% les chances de recevoir une aide chez les personnes en situation de dépendance.
* **Hétérogénéité sociale** : L’intensité de l’aide familiale deux fois plus élevée chez les ouvriers que chez les cadres.
* **Complémentarité aide publique/privée** : Les aides publiques sont associées positivement à l’aide familiale (logique de synergie plutôt que substitution)

---

### Lecture du projet
Ce travail met en évidence :
* le rôle central et structurel de la famille dans le soutien des personnes en situation de dépendance 
* la persistance des inégalités sociales limitant l’accès à une aide professionnelle
* une logique de complémentarité entre action publique et familiale

## Code
[Script_aidant_dependance.do](./Script_aidant_dependance.do)

## Rapport écrit
**[Lire ou télécharger le rapport complet (PDF)](./Rapport_écrit_aide_familiale_dependance_N.mounsi.pdf)**
