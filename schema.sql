CREATE TABLE IF NOT EXISTS fields(
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    region VARCHAR(100) NOT NULL,
    block VARCHAR(50),                    -- NPD block or license area

    operator VARCHAR(100) NOT NULL,
    partners VARCHAR(255),
    status ENUM("producing", "shut-in", "development", "abandoned") DEFAULT "producing",

    discovery_year INT NOT NULL,
    onstream_date DATE,
    abandonment_date DATE,

    reservoir VARCHAR(100),

    water_depth DECIMAL(6,1),             -- Water depth in meters, if offshore

    latitude DECIMAL(8,6) NOT NULL,
    longitude DECIMAL(9,6) NOT NULL,

    field_type ENUM("oil", "gas", "oil & gas") NOT NULL
);

CREATE TABLE IF NOT EXISTS field_metrics (
    id INT PRIMARY KEY AUTO_INCREMENT,
    field_id INT NOT NULL,
    year YEAR NOT NULL,
    estimated_oil_reserves DECIMAL(12,2), -- in million Sm³
    estimated_gas_reserves DECIMAL(12,2), -- in million Sm³
    production_capacity_oil DECIMAL(8,2), -- Max production rate in Sm³/day
    production_capacity_gas DECIMAL(8,2), -- Max production rate in Sm³/day
    
    FOREIGN KEY (field_id) REFERENCES fields(id)
);


CREATE TABLE IF NOT EXISTS well_types(
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL
);

CREATE TABLE IF NOT EXISTS wells(
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    wellbore_id VARCHAR(50),             -- Identifier used by NPD / Equinor
    field_id INT NOT NULL,
    type_id INT NOT NULL,

    status ENUM("production", "shut-in", "drilling", "p&a") NOT NULL,
    completion_type ENUM("vertical", "horizontal", "multilateral"),
    spud_date DATE NOT NULL,
    completion_date DATE,

    latitude DECIMAL(8,6) NOT NULL,
    longitude DECIMAL(9,6) NOT NULL,

    FOREIGN KEY(field_id) REFERENCES fields(id),
    FOREIGN KEY(type_id) REFERENCES well_types(id)
);

CREATE TABLE IF NOT EXISTS well_specs (
    id INT PRIMARY KEY AUTO_INCREMENT,
    well_id INT NOT NULL,
    
    total_depth DECIMAL(7,1) NOT NULL,   -- Measured depth (MD) in meters: Total drilled length
    tvd DECIMAL(7,1),                    -- True Vertical Depth in meters
    elevation_kb DECIMAL(6,1),           -- Kelly Bushing elevation above sea level in meters
    elevation_seabed DECIMAL(6,1),       -- Seabed elevation at wellhead in meters
    tubing_size DECIMAL(3,1) NOT NULL,   -- Inner diameter of tubing in inches
    casing_size DECIMAL(3,1),            -- Outer diameter of casing in inches
    reservoir VARCHAR(100),
    
    FOREIGN KEY (well_id) REFERENCES wells(id)
);

CREATE TABLE IF NOT EXISTS production(
    id INT PRIMARY KEY AUTO_INCREMENT,
    well_id INT NOT NULL,
    production_date DATE NOT NULL,

    oil_volume DECIMAL(10,2) NOT NULL CHECK (oil_volume >= 0), -- Oil produced (m³)
    gas_volume DECIMAL(10,2) NOT NULL CHECK (gas_volume >= 0), -- Gas produced (Sm³)
    watercut DECIMAL(5,2) NOT NULL CHECK (watercut >= 0 AND watercut <= 100), -- % water in produced fluid
    water_volume DECIMAL(10,2) NOT NULL CHECK (water_volume >= 0),

    on_stream_hours DECIMAL(5,2) NOT NULL,
    off_stream_hours DECIMAL(5,2),

    gas_flare DECIMAL(10,2) NOT NULL CHECK (gas_flare >= 0),

    downhole_pressure DECIMAL(6,2),
    downhole_temp DECIMAL(5,2),
    wellhead_pressure DECIMAL(6,2),
    choke_pct DECIMAL(5,2),

    FOREIGN KEY(well_id) REFERENCES wells(id)
);

CREATE TABLE IF NOT EXISTS equipment(
    id INT PRIMARY KEY AUTO_INCREMENT,
    well_id INT NOT NULL,

    type VARCHAR(100) NOT NULL,             -- e.g pump, valve, separator
    model VARCHAR(100) NOT NULL,
    serial_number VARCHAR(50) NOT NULL,
    install_date DATE,
    last_maintenance DATE,
    manufacturer VARCHAR(100),
    subsystem VARCHAR(50),
    status ENUM("pending", "operational", "broken", "maintenance") NOT NULL,

    FOREIGN KEY(well_id) REFERENCES wells(id)
);

CREATE TABLE IF NOT EXISTS equipment_maintenance (
    id INT PRIMARY KEY AUTO_INCREMENT,
    equipment_id INT NOT NULL,
    maintenance_date DATE NOT NULL,
    notes TEXT,
    
    FOREIGN KEY (equipment_id) REFERENCES equipment(id)
);

CREATE TABLE IF NOT EXISTS incidents(
    id INT PRIMARY KEY AUTO_INCREMENT,
    well_id INT NOT NULL,

    incident_date DATE NOT NULL,
    type VARCHAR(100) NOT NULL,
    severity ENUM("low", "medium", "high") NOT NULL,
    status ENUM ("open", "closed", "investigating") DEFAULT "open",
    description TEXT,

    resolution_date DATE,
    resolution_notes TEXT,

    FOREIGN KEY(well_id) REFERENCES wells(id)
);

-- INDEXES

CREATE INDEX IF NOT EXISTS idx_equipment_well_id ON equipment(well_id);
CREATE INDEX IF NOT EXISTS idx_incidents_well_id ON incidents(well_id);
CREATE INDEX IF NOT EXISTS idx_production_well_date ON production(well_id, production_date);
CREATE INDEX IF NOT EXISTS idx_equipment_maintenance_equipment_date ON equipment_maintenance(equipment_id, maintenance_date);
CREATE INDEX IF NOT EXISTS idx_field_metrics_field_year ON field_metrics(field_id, year);
CREATE INDEX IF NOT EXISTS idx_fields_location ON fields(latitude, longitude);
CREATE INDEX IF NOT EXISTS idx_wells_field_id ON wells(field_id);
CREATE INDEX IF NOT EXISTS idx_wells_type_id ON wells(type_id);

-- VIEWS

CREATE OR REPLACE VIEW view_first_10_fields AS
SELECT id, name
FROM fields
ORDER BY name
LIMIT 10;

CREATE OR REPLACE VIEW view_unresolved_high_incidents AS
SELECT id, description, severity, well_id, resolution_date
FROM incidents
WHERE severity = 'high'
  AND resolution_date IS NULL;

CREATE OR REPLACE VIEW view_wells_fields AS
SELECT wells.name AS well,
       fields.name AS field
FROM wells
JOIN fields ON fields.id = wells.field_id
ORDER BY fields.name, wells.name;

CREATE OR REPLACE VIEW view_operational_equipment AS
SELECT id, model, type, status
FROM equipment
WHERE status = 'operational'
ORDER BY type, model;

CREATE OR REPLACE VIEW view_equipment_maintenance AS
SELECT equipment.id,
       equipment.last_maintenance,
       equipment_maintenance.maintenance_date
FROM equipment
LEFT JOIN equipment_maintenance ON equipment_maintenance.equipment_id = equipment.id
ORDER BY equipment.last_maintenance;

CREATE OR REPLACE VIEW view_alvheim_incidents AS
SELECT incidents.id,
       incidents.description,
       incidents.severity,
       incidents.well_id,
       incidents.resolution_date
FROM incidents
JOIN wells ON wells.id = incidents.well_id
JOIN fields ON fields.id = wells.field_id
WHERE fields.name = 'Alvheim';

CREATE OR REPLACE VIEW view_fields_wells AS
SELECT fields.name AS field_name,
       wells.name AS well_name
FROM fields
JOIN wells ON wells.field_id = fields.id
ORDER BY fields.name;

CREATE OR REPLACE VIEW view_wells_with_equipment AS
SELECT wells.name AS well_name,
       equipment.id AS equipment_id,
       equipment.model
FROM wells
JOIN equipment ON equipment.well_id = wells.id
WHERE equipment.install_date IS NOT NULL;

CREATE OR REPLACE VIEW view_incident_severity_count AS
SELECT severity,
       COUNT(*) AS count
FROM incidents
GROUP BY severity
ORDER BY count DESC;

CREATE OR REPLACE VIEW view_wells_per_field AS
SELECT fields.id AS field_id,
       fields.name AS field_name,
       COUNT(wells.id) AS wells_amount
FROM wells
JOIN fields ON fields.id = wells.field_id
GROUP BY fields.id, fields.name;

CREATE OR REPLACE VIEW view_incidents_per_well AS
SELECT wells.id,
       wells.name,
       COUNT(incidents.id) AS incidents
FROM wells
LEFT JOIN incidents ON incidents.well_id = wells.id
GROUP BY wells.id
ORDER BY incidents DESC;

CREATE OR REPLACE VIEW view_top3_fields_incidents AS
SELECT fields.id,
       fields.name,
       COUNT(incidents.id) AS incidents
FROM incidents
JOIN wells ON wells.id = incidents.well_id
LEFT JOIN fields ON fields.id = wells.field_id
GROUP BY fields.id
ORDER BY incidents DESC
LIMIT 3;
