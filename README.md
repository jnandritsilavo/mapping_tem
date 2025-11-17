# mapping_tem
Mapping TEM est une application destinée à la collecte de points GPS pour recenser les groupes locaux TEM (Fivondronana) à travers l’ensemble des provinces, régions, districts, communes et fokontany.

Elle permet de capturer des coordonnées géographiques précises ainsi que des informations administratives détaillées concernant les groupes locaux TEM.
---

## 🎯 Objectif

- Localiser précisément chaque groupe local à l'aide du GPS (latitude / longitude / altitude)
- Enregistrer les informations administratives (province, région, district, commune, fokontany)
- Associer les informations ecclésiastiques (synode, territoire, groupement, contact)
- Centraliser toutes les données dans une base MySQL pour analyse et cartographie

---

## 🗄️ Base de données

Base : `mapping_tem`  
Table principale : `gps_points`

Champs principaux :

- Coordonnées GPS : latitude, longitude, altitude, précision
- Informations administratives : province, région, district, commune, fokontany
- Informations ecclésiastiques : church, church_synod, territory, group_name
- Métadonnées du collecteur
- Statut de synchronisation

Le script SQL complet est dans `schema.sql`.

## 🚀 Installation

``` bash
git clone https://github.com/jnandritsilavo/mapping_tem.git
cd mapping_tem
mysql -u root -p < schema.sql
```

## 📡 Exemple JSON

``` json
{
  "point_code": "PNT-0001",
  "latitude": -18.8792,
  "longitude": 47.5079,
  "province": "Antananarivo",
  "church": "FJKM Ambodirano"
}
```

## 🤝 Contribution

Fork → Branche → Commit → Pull Request

## 📝 Licence

"Tily indray andro, Tily mandraikizay"
