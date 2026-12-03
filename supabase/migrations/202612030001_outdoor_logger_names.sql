with desired(device_code, display_name, description) as (
  values
    ('aq_outdoor01', 'Synergy Building', 'IIT Delhi campus'),
    ('aq_outdoor02', 'Amaltas Guest House', 'IIT Delhi campus'),
    ('aq_outdoor03', 'Children’s Park', 'IIT Delhi campus'),
    ('aq_outdoor04', 'Zanskar Hostel Security Area', 'IIT Delhi campus'),
    ('aq_outdoor05', 'Micromodel Complex', 'IIT Delhi campus'),
    ('aq_outdoor06', 'Academic Block 6', 'IIT Delhi campus')
)
update public.devices as device
set display_name = desired.display_name,
    description = desired.description
from desired
where device.device_code = desired.device_code
  and (device.display_name, device.description) is distinct from (desired.display_name, desired.description);
