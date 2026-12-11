-- TiDB equivalent of the original schema scan: remove known legacy audit columns if present.
ALTER TABLE `users` DROP COLUMN IF EXISTS `usr_host_ts`, DROP COLUMN IF EXISTS `usr_local_ts`, DROP COLUMN IF EXISTS `usr_crud_value`;
ALTER TABLE `user_credentials` DROP COLUMN IF EXISTS `ucr_host_ts`, DROP COLUMN IF EXISTS `ucr_local_ts`, DROP COLUMN IF EXISTS `ucr_crud_value`;
ALTER TABLE `user_password_history` DROP COLUMN IF EXISTS `uph_host_ts`, DROP COLUMN IF EXISTS `uph_local_ts`, DROP COLUMN IF EXISTS `uph_crud_value`;
ALTER TABLE `user_roles` DROP COLUMN IF EXISTS `ur_host_ts`, DROP COLUMN IF EXISTS `ur_local_ts`, DROP COLUMN IF EXISTS `ur_crud_value`;
ALTER TABLE `roles` DROP COLUMN IF EXISTS `rol_host_ts`, DROP COLUMN IF EXISTS `rol_local_ts`, DROP COLUMN IF EXISTS `rol_crud_value`;
ALTER TABLE `customers` DROP COLUMN IF EXISTS `cus_host_ts`, DROP COLUMN IF EXISTS `cus_local_ts`, DROP COLUMN IF EXISTS `cus_crud_value`;
ALTER TABLE `customer_details` DROP COLUMN IF EXISTS `cud_host_ts`, DROP COLUMN IF EXISTS `cud_local_ts`, DROP COLUMN IF EXISTS `cud_crud_value`;
ALTER TABLE `customer_addresses` DROP COLUMN IF EXISTS `cad_host_ts`, DROP COLUMN IF EXISTS `cad_local_ts`, DROP COLUMN IF EXISTS `cad_crud_value`;
ALTER TABLE `customer_emails` DROP COLUMN IF EXISTS `cem_host_ts`, DROP COLUMN IF EXISTS `cem_local_ts`, DROP COLUMN IF EXISTS `cem_crud_value`;
ALTER TABLE `customer_phone_numbers` DROP COLUMN IF EXISTS `cph_host_ts`, DROP COLUMN IF EXISTS `cph_local_ts`, DROP COLUMN IF EXISTS `cph_crud_value`;
ALTER TABLE `customer_identity_proofs` DROP COLUMN IF EXISTS `cip_host_ts`, DROP COLUMN IF EXISTS `cip_local_ts`, DROP COLUMN IF EXISTS `cip_crud_value`;
ALTER TABLE `customer_classification_types` DROP COLUMN IF EXISTS `cct_host_ts`, DROP COLUMN IF EXISTS `cct_local_ts`, DROP COLUMN IF EXISTS `cct_crud_value`;
ALTER TABLE `branches` DROP COLUMN IF EXISTS `bra_host_ts`, DROP COLUMN IF EXISTS `bra_local_ts`, DROP COLUMN IF EXISTS `bra_crud_value`;
ALTER TABLE `employee_profile` DROP COLUMN IF EXISTS `emp_host_ts`, DROP COLUMN IF EXISTS `emp_local_ts`, DROP COLUMN IF EXISTS `emp_crud_value`;
