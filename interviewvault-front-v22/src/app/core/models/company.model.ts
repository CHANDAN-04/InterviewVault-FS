export interface Company {
  companyId: number;
  name: string;
  logoUrl: string | null;
  description: string | null;
}

export interface CompanyRequest {
  name: string;
  logoUrl?: string;
  description?: string;
}
