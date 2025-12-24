CREATE TABLE IF NOT EXISTS attraction (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(255) NOT NULL,
  description TEXT
);

INSERT INTO attraction (name, description) VALUES
('Waterfall', 'Beautiful waterfall surrounded by nature'),
('Museum', 'Local history museum with historical artifacts'),
('Art Gallery', 'Modern art gallery featuring local artists'),
('City Park', 'Large public park with walking trails and picnic areas'),
('Zoo', 'Family-friendly zoo with a variety of animals'),
('Aquarium', 'Indoor aquarium showcasing marine life'),
('Historic Castle', 'Medieval castle open for guided tours'),
('Science Center', 'Interactive science exhibits for all ages'),
('Botanical Garden', 'Garden with rare plants and seasonal flowers'),
('Observation Tower', 'Tower offering panoramic city views');
