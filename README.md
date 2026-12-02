<h1 align="center">🚌 DataTransit</h1>

<p align="center">
  <b>An information system for public transportation, inspired by Bogotá's TransMilenio and SITP.</b>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Oracle-F80000?style=for-the-badge&logo=oracle&logoColor=white" alt="Oracle" />
  <img src="https://img.shields.io/badge/PL%2FSQL-F80000?style=for-the-badge&logo=oracle&logoColor=white" alt="PL/SQL" />
  <img src="https://img.shields.io/badge/SQL-4479A1?style=for-the-badge&logo=databricks&logoColor=white" alt="SQL" />
</p>

<p align="center">
  Final project for <i>Modelos y Servicios de Datos</i> (MYSD) · Escuela Colombiana de Ingeniería Julio Garavito
</p>

---

## 🚍 What is it?

DataTransit models how a city's public transportation system runs day to day: the companies that operate the buses, their vehicles and drivers, the stations and routes, and the passengers who travel with their cards.

All of it lives in an Oracle database that keeps the information consistent and lets each person do exactly what their role allows.

## ✨ Features

- 🏢 **Operations management**: operating companies, vehicles, maintenance and drivers.
- 🗺️ **Network management**: trunk lines, feeder and zonal routes, stations and platforms.
- 💳 **Passengers and cards**: users, fares, card top-ups and system entries.
- 🔒 **Reliable data**: business rules are enforced directly in the database, so invalid data never gets in.
- 👥 **Role-based access**: separate access for passengers, drivers, staff and managers.
- ✅ **Tested**: every module includes scripts with valid and invalid cases, plus acceptance tests based on user stories.

## 👥 User roles

| Role | What they can do |
|---|---|
| 🧍 Passenger | Get a new card and check their cards |
| 🚌 Driver | Register and check vehicles |
| 🧑‍💼 Staff | Manage stations, vehicle maintenance and passenger accounts |
| 👔 Manager | Manage operating companies, drivers, vehicles, routes and staff |

## 📁 Project structure

```
DataTransit/
├── install.sql                     runs the whole project in order
├── 01-integridad-declarativa/      tables, keys, constraints and sample data
├── 02-integridad-procedimental/    triggers and business rules
├── 03-datos/                       indexes and views
├── 04-componentes/                 CRUD packages
├── 05-seguridad/                   actor packages, roles and permissions
├── 06-pruebas/                     acceptance tests (user stories)
└── docs/DataTransit.asta           UML model (Astah)
```

Each module has a `Master.sql` that runs it on its own. Files ending in **OK** contain cases that must succeed, files ending in **NoOK** contain cases the database must reject, and files starting with **X** remove what the module creates.

## 🚀 How to run it

You need access to an **Oracle Database** (it works with the free edition, Oracle Database Free) and a client such as **SQL Developer** or **SQL\*Plus**.

1. Clone the repository:
   ```bash
   git clone https://github.com/Carde1941/DataTransit.git
   cd DataTransit
   ```
2. Connect to your Oracle schema from SQL\*Plus or SQL Developer.
3. Run the full installation:
   ```sql
   @install.sql
   ```

## 👥 Team

- **Juan Diego Castaño Parra** · [GitHub](https://github.com/Carde1941)
- **[Teammate's full name] García**

---

<p align="center"><sub>Academic project · non-commercial</sub></p>
