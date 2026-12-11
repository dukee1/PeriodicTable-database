# Periodic Table Database

A Bash script that looks up chemical elements in a PostgreSQL database.

## Files

| File | Description |
| --- | --- |
| `element.sh` | Script that prints information about an element |
| `periodic_table.sql` | Database dump (elements 1–10) |

## Requirements

- Bash
- PostgreSQL (the dump was made with version 12)

## Setup

```bash
# restore the database
psql -U postgres -f periodic_table.sql

chmod +x element.sh
```

## Usage

Pass an atomic number, symbol or name (symbols and names are case-sensitive):

```bash
./element.sh 1
./element.sh H
./element.sh Hydrogen
```

Output:

```text
The element with atomic number 1 is Hydrogen (H). It's a nonmetal, with a mass of 1.008 amu. Hydrogen has a melting point of -259.1 celsius and a boiling point of -252.9 celsius.
```

## Database schema

- `elements`: `atomic_number`, `symbol`, `name`
- `properties`: `atomic_number`, `atomic_mass`, `melting_point_celsius`, `boiling_point_celsius`, `type_id`
- `types`: `type_id`, `type`