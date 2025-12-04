# Oil Field Operations Database – Design Document

## Overview

This database models oil field operations, focusing on wells, production, installed equipment, and operational incidents. It is designed to support analysis of production trends, equipment reliability, and field-level performance while maintaining realistic oilfield attributes.

The database enables efficient reporting, querying, and aggregation of field operations data for operational decision-making.

---

## Scope

### In Scope

The database tracks:

- **Oil Fields**: location, type, status, and reserves.
- **Wells**: characteristics including depth, completion type, and status.
- **Production**: monthly oil, gas, and water production volumes per well.
- **Equipment**: installed components at wells and their operational status.
- **Operational Incidents**: events affecting wells, with severity and resolution details.

### Out of Scope

The database **does not track**:

- Daily or real-time sensor readings.
- Financial or cost data.
- Personnel (employees or contractors).
- Detailed maintenance workflows.
- Geological simulation or reservoir modeling.

---

## Functional Requirements

Users of the database should be able to:

- View and query wells by field, type, or status.
- Analyze production data for individual wells.
- Compare production across fields or regions.
- Identify wells with equipment issues or incidents.
- Evaluate trends such as declining production, high watercut, or equipment downtime.

**Beyond scope:**

- Predicting production or performing simulations within SQL.
- Real-time monitoring or alerting.
- Editing operational workflows via the database.

---

## Data Model & Entities

### Fields

**Attributes:**

`id, name, region, block, operator, partners, status, discovery_year, onstream_date, abandonment_date, reservoir, water_depth, estimated_oil_reserves, estimated_gas_reserves, production_capacity_oil, production_capacity_gas, latitude, longitude, field_type`

- Represents oil and gas fields.
- Allows grouping wells by geography, type, and operator.
- **Constraints:** valid GPS ranges, logical discovery/onstream/abandonment dates, ENUMs for status and field type.

---

### Well Types

**Attributes:**  
`id, name`

- Categorizes wells for consistency (e.g., vertical, horizontal, multilateral).

---

### Wells

**Attributes:**

`id, name, wellbore_id, field_id, type_id, status, completion_type, spud_date, completion_date, total_depth, tvd, elevation_kb, elevation_seabed, tubing_size, casing_size, latitude, longitude, reservoir`

- Core entity representing individual wells.
- **Constraints:** `total_depth > 0`, `tvd <= total_depth`, tubing/casing positive, spud ≤ completion, GPS ranges.

---

### Production

**Attributes:**

`id, well_id, production_date, oil_volume, gas_volume, watercut, water_volume, on_stream_hours, off_stream_hours, gas_flare, downhole_pressure, downhole_temp, wellhead_pressure, choke_pct`

- Stores monthly production metrics per well.
- **Constraints:** volumes ≥ 0, watercut 0–100%, on_stream_hours + off_stream_hours ≤ 24.

---

### Equipment

**Attributes:**

`id, well_id, type, model, serial_number, install_date, last_maintenance, manufacturer, subsystem, status`

- Tracks components installed at wells.
- **Constraints:** last_maintenance ≥ install_date, install_date ≤ current date, ENUM for status.

---

### Incidents

**Attributes:**

`id, well_id, incident_date, type, severity, status, description, resolution_date, resolution_notes`

- Tracks operational interruptions at wells.
- **Constraints:** resolution_date ≥ incident_date, severity and status ENUM.

---

## Optimizations

- Indexes on foreign keys (`well_id`, `field_id`, `type_id`) to improve query performance.
- Views combine wells, fields, production, equipment, and incidents for simplified reporting.

---

## Views Included

- `view_first_10_fields` – lists first 10 fields alphabetically.
- `view_unresolved_high_incidents` – incidents with high severity and no resolution.
- `view_wells_fields` – wells with their corresponding fields.
- `view_operational_equipment` – operational equipment sorted by type and model.
- `view_equipment_maintenance` – equipment with maintenance history.
- `view_alvheim_incidents` – incidents for Alvheim field.
- `view_fields_wells` – fields with their wells.
- `view_wells_with_equipment` – wells that have installed equipment.
- `view_incident_severity_count` – count of incidents by severity.
- `view_wells_per_field` – number of wells per field.
- `view_incidents_per_well` – number of incidents per well.
- `view_top3_fields_incidents` – top 3 fields with most incidents.

---

## Limitations

- Monthly production granularity may miss short-term fluctuations.
- Equipment status is simplified; detailed maintenance history is not fully represented.
- Incident descriptions are unstructured text, limiting detailed analysis.
- Reservoir characteristics, financial data, and workforce information are not included.
