-- Get the first 10 fields ordered alphabetically by name
SELECT id,
       name
FROM fields
ORDER BY name
LIMIT 10;


-- Get incidents with high severity that have no resolution date
SELECT id,
       description,
       severity,
       well_id,
       resolution_date
FROM incidents
WHERE severity = 'high'
  AND resolution_date IS NULL;


-- Show the relation between wells and fields, including well and field names, sorted alphabetically
SELECT wells.name AS well,
       fields.name AS field
FROM wells
JOIN fields
     ON fields.id = wells.field_id
ORDER BY fields.name,
         wells.name;


-- Get all operational equipment, ordered by type and model
SELECT id,
       model,
       type,
       status
FROM equipment
WHERE status = 'operational'
ORDER BY type,
         model;


-- Get equipment ID and maintenance timestamps, including equipment with no maintenance records
SELECT equipment.id,
       equipment.last_maintenance,
       equipment_maintenance.maintenance_date
FROM equipment
LEFT JOIN equipment_maintenance
       ON equipment_maintenance.equipment_id = equipment.id
ORDER BY equipment.last_maintenance;


-- Get all incidents for the Alvheim field and their corresponding wells
SELECT incidents.id,
       incidents.description,
       incidents.severity,
       incidents.well_id,
       incidents.resolution_date
FROM incidents
JOIN wells
     ON wells.id = incidents.well_id
JOIN fields
     ON fields.id = wells.field_id
WHERE fields.name = 'Alvheim';


-- List fields and their wells, ordered by field name
SELECT fields.name AS field_name,
       wells.name AS well_name
FROM fields
JOIN wells
     ON wells.field_id = fields.id
ORDER BY fields.name;


-- Get wells that have equipment with an installation date, showing well name, equipment ID, and model
SELECT wells.name AS well_name,
       equipment.id AS equipment_id,
       equipment.model
FROM wells
JOIN equipment
     ON equipment.well_id = wells.id
WHERE equipment.install_date IS NOT NULL;


-- Show how many incidents exist per severity level, sorted from highest to lowest
SELECT severity,
       COUNT(*) AS count
FROM incidents
GROUP BY severity
ORDER BY count DESC;


-- Show how many wells exist in each field, including the field name
SELECT fields.id AS field_id,
       fields.name AS field_name,
       COUNT(wells.id) AS wells_amount
FROM wells
JOIN fields
     ON fields.id = wells.field_id
GROUP BY fields.id, fields.name;

-- Insert a new field called "Balder"
INSERT INTO fields
(name, region, block, operator, partners, status, discovery_year, onstream_date, abandonment_date, reservoir, water_depth, latitude, longitude, field_type)
VALUES("Balder", "North Sea", "25/12", "Equinor", NULL, "Producing", 1998, "2001-05-15", NULL, "Sandstone", 140, 59.8765, 2.5432, "oil");

-- Insert a new well for the "Balder" field
INSERT INTO wells
(name, wellbore_id, field_id, type_id, status, completion_type, spud_date, completion_date, latitude, longitude)
VALUES("Balder-A", "WB-25/11-1", (SELECT id FROM fields WHERE name = "Balder"), (SELECT id FROM well_types WHERE name = "Production"), "production", "horizontal", "1998-06-01", "1998-12-15", 59.8765, 2.5432);

-- Insert a new incident linked to Balder-A well
INSERT INTO incidents
(well_id, incident_date, `type`, severity, status, description, resolution_date, resolution_notes)
VALUES((SELECT id FROM wells WHERE name = "Balder-A"), "2025-11-20", "Equipment Failure", "high", "investigating", "Pressure anomaly detected in subsea control module", NULL, NULL);

-- Update incident linked to Balder-A well severity to low
UPDATE incidents
SET severity = "low"
WHERE id = 11;

-- Update status from maintenance to operational
UPDATE equipment
SET status = "operational"
WHERE id = 2;

-- Delete incident on given foreign key
DELETE FROM incidents
WHERE well_id =
	(SELECT id FROM wells WHERE name = "Balder-A");

DELETE FROM incidents
WHERE severity = "low";

-- Find all incidents resolved more than 3 days after the incident date
SELECT *
FROM incidents
WHERE resolution_date IS NOT NULL
  AND DATEDIFF(resolution_date, incident_date) > 3;

-- Lists all wells with the total number of incidents each well has
SELECT wells.id,
	   wells.name,
	   COUNT(incidents.id) AS incidents
FROM wells
LEFT JOIN incidents
	ON incidents.well_id = wells.id
GROUP BY wells.id
ORDER BY incidents DESC;

-- Shows the top 3 fields with the highest number of incidents, counting incidents through their wells
SELECT fields.id,
	   fields.name,
	   COUNT(incidents.id) AS incidents
FROM incidents
JOIN wells
	ON wells.id = incidents.well_id
LEFT JOIN fields
	ON fields.id = wells.field_id
GROUP BY fields.id
ORDER BY incidents DESC
LIMIT 3;