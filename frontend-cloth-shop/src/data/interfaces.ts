export interface Product {
  id: number;
  name: string;
  category: string;
  brand: string;
  color: string;
  size: string;
  price: number;
  amount: number;
}

export interface CreateProductRequest {
  categoryId: number;
  brandId: number;
  colorId: number;
  sizeId: number;
  price: number;
  amount: number;
}

export interface UpdateProductRequest {
  price?: number;
  amount?: number;
}

export interface SearchParams {
  name?: string;
  categoryId?: number;
  brandId?: number;
  colorId?: number;
  sizeId?: number;
  minPrice?: number;
  maxPrice?: number;
}

export interface ErrorResponse {
  timestamp: string;
  status: number;
  error: string;
  message: string;
  path: string;
  validationErrors?: Record<string, string>;
}

export interface ProductFilters {
  categoryId?: number;
  brandId?: number;
  colorId?: number;
  sizeId?: number;
  minPrice?: number;
  maxPrice?: number;
}

export type PriceSort = "asc" | "desc" | undefined;
