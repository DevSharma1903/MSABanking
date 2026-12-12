declare const API_BASE_URL: string;
declare const EMAIL_VERIFICATION_BYPASS: boolean;

export const environment = {
  apiBaseUrl: typeof API_BASE_URL !== 'undefined' ? API_BASE_URL : '',
  emailVerificationBypass: typeof EMAIL_VERIFICATION_BYPASS !== 'undefined' && EMAIL_VERIFICATION_BYPASS,
};
