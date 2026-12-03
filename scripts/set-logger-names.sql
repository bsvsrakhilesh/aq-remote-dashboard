-- Display names and location labels for the deployed logger fleet.
-- Device codes, credentials, sensor settings, and telemetry are not changed.
with desired(device_code, display_name, description) as (
  values
    ('aq_outdoor01', 'Synergy Building', 'IIT Delhi campus'),
    ('aq_outdoor02', 'Amaltas Guest House', 'IIT Delhi campus'),
    ('aq_outdoor03', 'Children’s Park', 'IIT Delhi campus'),
    ('aq_outdoor04', 'Zanskar Hostel Security Area', 'IIT Delhi campus'),
    ('aq_outdoor05', 'Micromodel Complex', 'IIT Delhi campus'),
    ('aq_outdoor06', 'Academic Block 6', 'IIT Delhi campus'),
    ('aq_indoor01', 'III LT 3 INSIDE near whiteboard', 'III LT 3'),
    ('aq_indoor02', 'III LT 3 INSIDE at the back', 'III LT 3'),
    ('aq_indoor03', 'III LT 3 INSIDE near entrance', 'III LT 3'),
    ('aq_indoor05', 'IV LT 4 inside', 'IV LT 4')
)
update public.devices as device
set display_name = desired.display_name,
    description = desired.description
from desired
where device.device_code = desired.device_code;
