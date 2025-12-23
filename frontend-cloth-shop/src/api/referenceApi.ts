import axios from "axios";

const API_BASE_URL = "http://localhost:8080/catalog/api/reference";

const api = axios.create({
  baseURL: API_BASE_URL,
  headers: {
    "Content-Type": "application/json",
  },
});

export interface FilterOption {
  id: number;
  name: string;
}

export const referenceApi = {
  getCategories: async (): Promise<FilterOption[]> => {
    const response = await api.get<FilterOption[]>("/categories");
    return response.data;
  },

  getBrands: async (): Promise<FilterOption[]> => {
    const response = await api.get<FilterOption[]>("/brands");
    return response.data;
  },

  getColors: async (): Promise<FilterOption[]> => {
    const response = await api.get<FilterOption[]>("/colors");
    return response.data;
  },

  getSizes: async (): Promise<FilterOption[]> => {
    const response = await api.get<FilterOption[]>("/sizes");
    return response.data;
  },
};
