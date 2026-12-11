-- TiDB equivalent of the original schema scan: remove known legacy audit columns if present.
ALTER TABLE `fd_accounts` DROP COLUMN IF EXISTS `fa_host_ts`, DROP COLUMN IF EXISTS `fa_local_ts`, DROP COLUMN IF EXISTS `fa_crud_value`;
ALTER TABLE `fd_interest_accrual` DROP COLUMN IF EXISTS `fia_host_ts`, DROP COLUMN IF EXISTS `fia_local_ts`, DROP COLUMN IF EXISTS `fia_crud_value`;
ALTER TABLE `fd_interest_payout` DROP COLUMN IF EXISTS `fip_host_ts`, DROP COLUMN IF EXISTS `fip_local_ts`, DROP COLUMN IF EXISTS `fip_crud_value`;
ALTER TABLE `fd_premature_closure` DROP COLUMN IF EXISTS `fpc_host_ts`, DROP COLUMN IF EXISTS `fpc_local_ts`, DROP COLUMN IF EXISTS `fpc_crud_value`;
ALTER TABLE `fd_maturity_instructions` DROP COLUMN IF EXISTS `fmi_host_ts`, DROP COLUMN IF EXISTS `fmi_local_ts`, DROP COLUMN IF EXISTS `fmi_crud_value`;
ALTER TABLE `fd_payout_accounts` DROP COLUMN IF EXISTS `fpa_host_ts`, DROP COLUMN IF EXISTS `fpa_local_ts`, DROP COLUMN IF EXISTS `fpa_crud_value`;
ALTER TABLE `fd_notices` DROP COLUMN IF EXISTS `fn_host_ts`, DROP COLUMN IF EXISTS `fn_local_ts`, DROP COLUMN IF EXISTS `fn_crud_value`;
ALTER TABLE `fd_statements` DROP COLUMN IF EXISTS `fs_host_ts`, DROP COLUMN IF EXISTS `fs_local_ts`, DROP COLUMN IF EXISTS `fs_crud_value`;
ALTER TABLE `fd_transactions` DROP COLUMN IF EXISTS `ft_host_ts`, DROP COLUMN IF EXISTS `ft_local_ts`, DROP COLUMN IF EXISTS `ft_crud_value`;
ALTER TABLE `fd_account_events` DROP COLUMN IF EXISTS `fae_host_ts`, DROP COLUMN IF EXISTS `fae_local_ts`, DROP COLUMN IF EXISTS `fae_crud_value`;
ALTER TABLE `account_holder_roles` DROP COLUMN IF EXISTS `ahr_host_ts`, DROP COLUMN IF EXISTS `ahr_local_ts`, DROP COLUMN IF EXISTS `ahr_crud_value`;
ALTER TABLE `transaction_types` DROP COLUMN IF EXISTS `tt_host_ts`, DROP COLUMN IF EXISTS `tt_local_ts`, DROP COLUMN IF EXISTS `tt_crud_value`;
ALTER TABLE `fd_product_ref` DROP COLUMN IF EXISTS `fpr_host_ts`, DROP COLUMN IF EXISTS `fpr_local_ts`, DROP COLUMN IF EXISTS `fpr_crud_value`;
ALTER TABLE `fd_user_ref` DROP COLUMN IF EXISTS `fur_host_ts`, DROP COLUMN IF EXISTS `fur_local_ts`, DROP COLUMN IF EXISTS `fur_crud_value`;
ALTER TABLE `fd_currency_ref` DROP COLUMN IF EXISTS `fcr_host_ts`, DROP COLUMN IF EXISTS `fcr_local_ts`, DROP COLUMN IF EXISTS `fcr_crud_value`;
ALTER TABLE `fd_rule_outcome_ref` DROP COLUMN IF EXISTS `fror_host_ts`, DROP COLUMN IF EXISTS `fror_local_ts`, DROP COLUMN IF EXISTS `fror_crud_value`;
ALTER TABLE `fd_role_type_ref` DROP COLUMN IF EXISTS `frtr_host_ts`, DROP COLUMN IF EXISTS `frtr_local_ts`, DROP COLUMN IF EXISTS `frtr_crud_value`;
