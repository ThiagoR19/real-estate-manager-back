ALTER TABLE conceptosPago
  ADD COLUMN `temporal` BOOLEAN NOT NULL DEFAULT FALSE AFTER `descripcion`;
