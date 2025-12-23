import { useState, useEffect, useMemo } from "react";
import { useNavigate } from "react-router-dom";
import { FiSearch, FiPlus, FiAlertCircle } from "react-icons/fi";
import type {
  PriceSort,
  Product,
  ProductFilters,
  SearchParams,
} from "../data/interfaces";
import { ProductCard } from "../components/ProductCard";
import { FilterSidebar } from "../components/Filter/FilterSidebar";
import { handleApiError } from "../api/handleApiError";
import { productApi } from "../api/api";
import { LoadingSpinner } from "../components/UI/LoadingSpinner";
import { SortDropdown } from "../components/UI/SortDropdown";

export const ProductsListPage = () => {
  const navigate = useNavigate();
  const [products, setProducts] = useState<Product[]>([]);
  const [loading, setLoading] = useState(true);
  const [searchTerm, setSearchTerm] = useState("");
  const [filters, setFilters] = useState<ProductFilters>({});
  const [priceSort, setPriceSort] = useState<PriceSort>(undefined);

  useEffect(() => {
    const fetchProducts = async () => {
      setLoading(true);
      try {
        const params: SearchParams = {
          ...filters,
          name: searchTerm || undefined,
        };

        const data = await productApi.searchProducts(params);
        setProducts(data);
      } catch (err) {
        handleApiError(err, "Failed to load products");
      } finally {
        setLoading(false);
      }
    };
    fetchProducts();
  }, [searchTerm, filters, priceSort]);

  const sortedProducts = useMemo(() => {
    if (!priceSort) return products;

    return [...products].sort((a, b) =>
      priceSort === "asc" ? a.price - b.price : b.price - a.price
    );
  }, [products, priceSort]);

  return (
    <div className="min-h-screen bg-linear-to-br from-gray-50 to-blue-50">
      {/* Header */}
      <div className="bg-white shadow-sm border-b border-gray-200">
        <div className="max-w-7xl mx-auto px-6 py-6">
          <div className="flex items-center justify-between mb-6">
            <div>
              <h1 className="text-3xl font-bold text-gray-900">
                Product Catalog
              </h1>
              <p className="text-gray-600 mt-1">
                Browse and manage your products
              </p>
            </div>

            <button
              onClick={() => navigate("/products/create")}
              className="flex items-center gap-2 bg-blue-600 hover:bg-blue-700 text-white px-6 py-3 rounded-xl font-medium transition-all duration-200 shadow-lg hover:shadow-xl hover:scale-105"
            >
              <FiPlus className="w-5 h-5" />
              Add Product
            </button>
          </div>

          {/* Search Bar */}
          <div className="relative">
            <FiSearch className="absolute left-4 top-1/2 -translate-y-1/2 w-5 h-5 text-gray-400" />
            <input
              type="text"
              placeholder="Search products by name..."
              value={searchTerm}
              onChange={(e) => setSearchTerm(e.target.value)}
              className="w-full pl-12 pr-4 py-3 border border-gray-300 rounded-xl focus:ring-2 focus:ring-blue-500 focus:border-transparent transition-all"
            />
          </div>
        </div>
      </div>

      {/* Main Content */}
      <div className="max-w-7xl mx-auto px-6 py-8">
        <div className="flex gap-8">
          {/* Sidebar Filters */}
          <aside className="w-80 shrink-0">
            <FilterSidebar filters={filters} onFilterChange={setFilters} />
          </aside>

          {/* Products Grid */}
          <main className="flex-1">
            {loading ? (
              <LoadingSpinner />
            ) : products.length === 0 ? (
              <div className="bg-white rounded-xl shadow-sm p-12 text-center">
                <FiAlertCircle className="w-16 h-16 text-gray-400 mx-auto mb-4" />
                <h3 className="text-xl font-semibold text-gray-900 mb-2">
                  No products found
                </h3>
                <p className="text-gray-600 mb-6">
                  Try adjusting your search or filters to find what you're
                  looking for
                </p>
                <button
                  onClick={() => {
                    setSearchTerm("");
                    setFilters({});
                  }}
                  className="text-blue-600 hover:text-blue-700 font-medium"
                >
                  Clear all filters
                </button>
              </div>
            ) : (
              <>
                <div className="mb-6 flex items-center justify-between">
                  <div className="text-gray-600">
                    Found{" "}
                    <span className="font-semibold text-gray-900">
                      {products.length}
                    </span>{" "}
                    products
                  </div>

                  <SortDropdown value={priceSort} onChange={setPriceSort} />
                </div>

                <div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-6">
                  {sortedProducts.map((product) => (
                    <ProductCard key={product.id} product={product} />
                  ))}
                </div>
              </>
            )}
          </main>
        </div>
      </div>
    </div>
  );
};
