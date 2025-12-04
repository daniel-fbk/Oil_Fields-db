INSERT INTO fields (name, region, block, operator, partners, status, discovery_year, onstream_date, abandonment_date, reservoir, water_depth, latitude, longitude, field_type)
VALUES
("Johan Sverdrup", "North Sea", "16/2-3", "Equinor", "Aker BP, Petoro, TotalEnergies", "producing", 2010, "2019-10-01", NULL, "Utsira High", 115.0, 59.5, 3.5, "oil & gas"),
("Statfjord", "North Sea", "34/10", "Equinor", "Petoro", "producing", 1974, "1979-01-01", "2032-12-31", "Statfjord Formation", 145.0, 61.0, 3.0, "oil & gas"),
("Oseberg", "North Sea", "30/6-5", "Equinor", "Petoro, ConocoPhillips", "producing", 1979, "1988-01-01", NULL, "Oseberg Formation", 110.0, 60.9, 4.3, "oil & gas"),
("Heidrun", "Norwegian Sea", "6507/8-6707/7", "Equinor", "Petoro", "producing", 1985, "1995-10-01", NULL, "Garn / Ile", 350.0, 64.2, 7.5, "oil & gas"),
("Alvheim", "North Sea", "24/7-8", "Aker BP", "Equinor, Petoro", "producing", 1998, "2008-06-08", NULL, "Alvheim Reservoir", 120.0, 61.6, 2.7, "oil & gas"),
("Norne", "Norwegian Sea", "6608/10-6608/11", "Equinor", "Aker BP", "producing", 1992, "1997-11-06", NULL, "Norne / Alvheim tie-back", 380.0, 64.3, 6.8, "oil"),
("Aasta Hansteen", "Norwegian Sea", "6500/8", "Equinor", "Vår Energi, Petoro", "producing", 1997, "2018-12-16", NULL, "Hansteen Reservoir", 1100.0, 66.0, 6.0, "gas"),
("Troll", "North Sea", "31/2-3", "Equinor", "Shell, Petoro", "producing", 1979, "1995-01-01", NULL, "Troll East", 300.0, 59.8, 2.9, "oil & gas"),
("Gullfaks", "North Sea", "34/10-11", "Equinor", "Petoro", "producing", 1978, "1986-01-01", NULL, "Gullfaks Reservoir", 150.0, 60.4, 3.2, "oil"),
("Edvard Grieg", "North Sea", "16/1-2", "Aker BP", "Equinor, Wintershall", "producing", 2007, "2015-01-01", NULL, "Utsira High", 120.0, 59.2, 3.3, "oil");

INSERT INTO well_types (name)
VALUES
("Production"),
("Injection"),
("Exploration"),
("Appraisal"),
("Water Injection");

INSERT INTO wells (name, wellbore_id, field_id, type_id, status, completion_type, spud_date, completion_date, latitude, longitude)
VALUES
("Sverdrup-01", "WB-S1", 1, 1, "production", "horizontal", "2018-01-10", "2019-09-30", 59.5, 3.5),
("Statfjord-A01", "WB-StA1", 2, 1, "production", "vertical", "1978-05-20", "1979-01-01", 61.0, 3.0),
("Oseberg-B02", "WB-O2", 3, 3, "drilling", "vertical", "1987-03-15", NULL, 60.9, 4.3),
("Heidrun-01", "WB-H1", 4, 1, "production", "horizontal", "1994-07-01", "1995-09-30", 64.2, 7.5),
("Alvheim-A01", "WB-A1", 5, 1, "production", "horizontal", "2007-02-01", "2008-05-31", 61.6, 2.7),
("Norne-FPSO1", "WB-N1", 6, 1, "production", "vertical", "1996-06-01", "1997-10-25", 64.3, 6.8),
("Hansteen-01", "WB-AH1", 7, 1, "production", "vertical", "2017-04-10", "2018-11-01", 66.0, 6.0),
("Troll-C01", "WB-T1", 8, 2, "shut-in", "vertical", "1990-01-15", "1990-12-20", 59.8, 2.9),
("Gullfaks-01", "WB-G1", 9, 1, "production", "horizontal", "1985-04-01", "1986-12-31", 60.4, 3.2),
("Grieg-01", "WB-Gg1", 10, 4, "production", "vertical", "2014-09-01", "2015-04-01", 59.2, 3.3);

INSERT INTO well_specs (well_id, total_depth, tvd, elevation_kb, elevation_seabed, tubing_size, casing_size, reservoir)
VALUES
(1, 3500, 3400, 60, -110, 7, 9.625, "Utsira High"),
(2, 3000, 2900, 55, -145, 6, 9.625, "Statfjord"),
(3, 2500, 2400, 50, -100, 6, 9.625, "Oseberg"),
(4, 3800, 3700, 65, -350, 7, 9.625, "Heidrun"),
(5, 3200, 3100, 60, -120, 6, 9.625, "Alvheim"),
(6, 3600, 3500, 62, -380, 7, 9.625, "Norne"),
(7, 3300, 3200, 59, -1100, 8, 9.625, "Hansteen Reservoir"),
(8, 3100, 3000, 57, -300, 6, 9.625, "Troll"),
(9, 3400, 3300, 60, -150, 7, 9.625, "Gullfaks"),
(10, 2800, 2700, 55, -120, 6, 9.625, "Utsira High");

INSERT INTO production (well_id, production_date, oil_volume, gas_volume, watercut, water_volume, on_stream_hours, off_stream_hours, gas_flare)
VALUES
(1, "2025-01-01", 1200.00, 3000.00, 5.0, 63.16, 24.00, 0.00, 200.00),
(2, "2025-01-01", 900.00, 2000.00, 10.0, 110.00, 24.00, 0.00, 150.00),
(3, "2025-01-01", 0.00, 0.00, 0.0, 0.00, 12.00, 12.00, 0.00),
(4, "2025-01-01", 1300.00, 4000.00, 8.0, 113.04, 24.00, 0.00, 300.00),
(5, "2025-01-01", 1100.00, 2500.00, 12.0, 150.00, 24.00, 0.00, 250.00),
(6, "2025-01-01", 800.00, 2200.00, 15.0, 141.18, 20.00, 4.00, 180.00),
(7, "2025-01-01", 500.00, 3500.00, 2.0, 10.20, 24.00, 0.00, 50.00),
(8, "2025-01-01", 0.00, 500.00, 0.0, 0.00, 16.00, 8.00, 0.00),
(9, "2025-01-01", 1400.00, 2800.00, 20.0, 350.00, 24.00, 0.00, 320.00),
(10, "2025-01-01", 700.00, 1500.00, 7.0, 52.50, 24.00, 0.00, 120.00);

INSERT INTO equipment (well_id, type, model, serial_number, install_date, last_maintenance, manufacturer, subsystem, status)
VALUES
(1, "Pump", "X1000", "SN-S1", "2020-05-01", "2024-01-15", "Schlumberger", "Production", "operational"),
(2, "Valve", "V500", "SN-StA1", "2015-07-01", "2023-06-10", "Baker Hughes", "Injection", "maintenance"),
(3, "Compressor", "C200", "SN-O2", "2019-03-01", "2024-05-05", "GE Oil & Gas", "Gas", "operational"),
(4, "Pump", "X2000", "SN-H1", "2018-11-01", "2024-02-20", "Schlumberger", "Production", "operational"),
(5, "Separator", "SEP-A1", "SN-A1", "2016-02-15", "2023-09-01", "TechnipFMC", "Process", "operational"),
(6, "Pump", "X1500", "SN-N1", "1998-12-01", "2023-12-12", "Schlumberger", "Production", "operational"),
(7, "Valve", "V750", "SN-AH1", "2017-08-01", "2024-03-10", "Baker Hughes", "Injection", "operational"),
(8, "Pump", "X1800", "SN-T1", "1989-01-01", "2024-01-01", "Schlumberger", "Production", "broken"),
(9, "Compressor", "C500", "SN-G1", "1986-06-01", "2023-11-05", "GE Oil & Gas", "Gas", "operational"),
(10, "Valve", "V400", "SN-Gg1", "2014-10-01", "2023-08-20", "Baker Hughes", "Process", "maintenance");

INSERT INTO equipment_maintenance (equipment_id, maintenance_date, notes)
VALUES
(1, "2024-01-15", "Annual inspection, all good"),
(2, "2023-06-10", "Valve seal replaced"),
(4, "2024-02-20", "Pump overhaul, replaced rotor"),
(6, "2023-12-12", "Performance test, passed"),
(7, "2024-03-10", "Valve calibration");

INSERT INTO incidents (well_id, incident_date, type, severity, status, description, resolution_date, resolution_notes)
VALUES
(1, "2023-06-01", "Oil leak", "medium", "closed", "Minor surface leak detected during inspection", "2023-06-03", "Leak sealed, no production impact"),
(2, "2022-11-15", "Valve failure", "high", "investigating", "Injection valve did not open correctly", NULL, NULL),
(3, "2024-02-20", "Drilling issue", "medium", "closed", "Unexpected formation pressure", "2024-02-22", "Managed with mud weight adjustment"),
(4, "2023-09-10", "Pump breakdown", "high", "closed", "Production pump failed", "2023-09-11", "Replaced pump"),
(5, "2023-12-01", "Separator malfunction", "low", "closed", "Routine check found seal wear", "2023-12-02", "Seal replaced"),
(6, "2021-07-05", "Corrosion", "medium", "closed", "Corrosion found in tubing", "2021-07-10", "Corrosion inhibitor increased"),
(7, "2024-04-25", "High vibration", "medium", "investigating", "Monitoring vibration on production riser", NULL, NULL),
(8, "2022-01-30", "Choke stuck", "high", "closed", "Choke valve stuck open", "2022-02-01", "Valve freed and inspection scheduled"),
(9, "2023-03-15", "Compressor issue", "medium", "closed", "Compressor temperature spike", "2023-03-16", "Adjusted operating parameters"),
(10, "2023-08-10", "Water ingress", "low", "closed", "Water found in well annulus", "2023-08-11", "Drainage implemented");
