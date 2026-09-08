-- Adds a new first stage, "Loaded from our Yiwu warehouses", before
-- "Departed Ningbo Port". Run this once against the existing production
-- database (e.g. via phpMyAdmin). Existing shipments keep whatever status
-- they're already at; only newly-created shipments start at loaded_yiwu.

ALTER TABLE shipments
  MODIFY COLUMN current_status ENUM(
    'loaded_yiwu',
    'departed_ningbo',
    'at_sea',
    'arrived_aqaba',
    'customs_clearance',
    'ready_for_delivery',
    'delivered'
  ) DEFAULT 'loaded_yiwu';

ALTER TABLE shipment_status_history
  MODIFY COLUMN status ENUM(
    'loaded_yiwu',
    'departed_ningbo',
    'at_sea',
    'arrived_aqaba',
    'customs_clearance',
    'ready_for_delivery',
    'delivered'
  ) NOT NULL;
