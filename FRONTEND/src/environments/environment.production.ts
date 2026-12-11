declare const API_BASE_URL: string;

export const environment = {
  apiBaseUrl: typeof API_BASE_URL !== 'undefined' ? API_BASE_URL : '',
};
