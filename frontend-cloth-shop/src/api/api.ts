import axios from "axios";
import type {
  CreateProductRequest,
  Product,
  SearchParams,
  UpdateProductRequest,
} from "../data/interfaces";

const API_BASE_URL = "http://localhost:8080/catalog/api/products";

const api = axios.create({
  baseURL: API_BASE_URL,
  headers: {
    "Content-Type": "application/json",
  },
});

export const productApi = {
  getAllProducts: async (): Promise<Product[]> => {
    const response = await api.get<Product[]>("");
    return response.data;
  },

  getProductById: async (id: number): Promise<Product> => {
    const response = await api.get<Product>(`/${id}`);
    return response.data;
  },

  createProduct: async (data: CreateProductRequest): Promise<Product> => {
    const response = await api.post<Product>("", data);
    return response.data;
  },

  updateProduct: async (
    id: number,
    data: UpdateProductRequest
  ): Promise<Product> => {
    const response = await api.patch<Product>(`/${id}`, data);
    return response.data;
  },

  deleteProduct: async (id: number): Promise<void> => {
    await api.delete(`/${id}`);
  },

  searchProducts: async (params: SearchParams): Promise<Product[]> => {
    const response = await api.get<Product[]>("/search", { params });
    return response.data;
  },
};

export default api;
