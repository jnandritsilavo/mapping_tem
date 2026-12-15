# mapping_tem

Mapping TEM is an application for collecting GPS points in order to record the local TEM groups (Fivondronana) across all provinces, regions, districts, communes and fokontany of Madagascar.

It captures precise geographic coordinates together with detailed administrative and organizational information about each local group.

## Goals

- Locate each local group precisely with GPS (latitude, longitude, altitude).
- Record administrative information: province, region, district, commune and fokontany.
- Associate church information: church, synod, territory, group name and contact.
- Centralize all data in a MySQL database for analysis and mapping.

## Repository contents

| File | Description |
|---|---|
| `schema.sql` | Complete MySQL schema |
| `data.xlsx` | Data already available for the project |
| `dictionnaire_gps_points.xlsx` | Data dictionary of the `gps_points` table (Excel format) |
| `LICENSE` | Apache License 2.0 |

## Database

- Database: `mapping_tem`
- Main table: `gps_points`

Main fields:

- GPS coordinates: latitude, longitude, altitude and accuracy.
- Administrative information: province, region, district, commune and fokontany.
- Church information: `church`, `church_synod`, `territory` and `group_name`.
- Collector metadata.
- Synchronization status.

## Installation

```bash
git clone https://github.com/jnandritsilavo/mapping_tem.git
cd mapping_tem
mysql -u root -p < schema.sql
```

## Example record

```json
{
  "point_code": "PNT-0001",
  "latitude": -18.8792,
  "longitude": 47.5079,
  "province": "Antananarivo",
  "church": "FJKM Ambodirano"
}
```

## Contributing

Fork the repository, create a branch, commit your changes and open a pull request.

## License

Released under the Apache License 2.0. See [LICENSE](LICENSE).
