-- TiDB equivalent of the original schema scan: remove known legacy audit columns if present.
ALTER TABLE `product` DROP COLUMN IF EXISTS `pro_host_ts`, DROP COLUMN IF EXISTS `pro_local_ts`, DROP COLUMN IF EXISTS `pro_crud_value`;
ALTER TABLE `product_category` DROP COLUMN IF EXISTS `pc_host_ts`, DROP COLUMN IF EXISTS `pc_local_ts`, DROP COLUMN IF EXISTS `pc_crud_value`;
ALTER TABLE `attribute_definitions` DROP COLUMN IF EXISTS `ad_host_ts`, DROP COLUMN IF EXISTS `ad_local_ts`, DROP COLUMN IF EXISTS `ad_crud_value`;
ALTER TABLE `product_attribute_values` DROP COLUMN IF EXISTS `pav_host_ts`, DROP COLUMN IF EXISTS `pav_local_ts`, DROP COLUMN IF EXISTS `pav_crud_value`;
ALTER TABLE `product_configuration_revision` DROP COLUMN IF EXISTS `pcr_host_ts`, DROP COLUMN IF EXISTS `pcr_local_ts`, DROP COLUMN IF EXISTS `pcr_crud_value`;
ALTER TABLE `product_currency_config` DROP COLUMN IF EXISTS `pcc_host_ts`, DROP COLUMN IF EXISTS `pcc_local_ts`, DROP COLUMN IF EXISTS `pcc_crud_value`;
ALTER TABLE `product_role_config` DROP COLUMN IF EXISTS `prc_host_ts`, DROP COLUMN IF EXISTS `prc_local_ts`, DROP COLUMN IF EXISTS `prc_crud_value`;
ALTER TABLE `product_rule` DROP COLUMN IF EXISTS `pr_host_ts`, DROP COLUMN IF EXISTS `pr_local_ts`, DROP COLUMN IF EXISTS `pr_crud_value`;
ALTER TABLE `rule_condition` DROP COLUMN IF EXISTS `rc_host_ts`, DROP COLUMN IF EXISTS `rc_local_ts`, DROP COLUMN IF EXISTS `rc_crud_value`;
ALTER TABLE `rule_outcome` DROP COLUMN IF EXISTS `ro_host_ts`, DROP COLUMN IF EXISTS `ro_local_ts`, DROP COLUMN IF EXISTS `ro_crud_value`;
ALTER TABLE `rule_type` DROP COLUMN IF EXISTS `rut_host_ts`, DROP COLUMN IF EXISTS `rut_local_ts`, DROP COLUMN IF EXISTS `rut_crud_value`;
ALTER TABLE `role_type` DROP COLUMN IF EXISTS `rot_host_ts`, DROP COLUMN IF EXISTS `rot_local_ts`, DROP COLUMN IF EXISTS `rot_crud_value`;
ALTER TABLE `charge_config` DROP COLUMN IF EXISTS `cc_host_ts`, DROP COLUMN IF EXISTS `cc_local_ts`, DROP COLUMN IF EXISTS `cc_crud_value`;
ALTER TABLE `charge_slab` DROP COLUMN IF EXISTS `cs_host_ts`, DROP COLUMN IF EXISTS `cs_local_ts`, DROP COLUMN IF EXISTS `cs_crud_value`;
ALTER TABLE `currency` DROP COLUMN IF EXISTS `cur_host_ts`, DROP COLUMN IF EXISTS `cur_local_ts`, DROP COLUMN IF EXISTS `cur_crud_value`;
ALTER TABLE `sweep_config` DROP COLUMN IF EXISTS `sc_host_ts`, DROP COLUMN IF EXISTS `sc_local_ts`, DROP COLUMN IF EXISTS `sc_crud_value`;
ALTER TABLE `gl_code_mapping` DROP COLUMN IF EXISTS `gcm_host_ts`, DROP COLUMN IF EXISTS `gcm_local_ts`, DROP COLUMN IF EXISTS `gcm_crud_value`;
