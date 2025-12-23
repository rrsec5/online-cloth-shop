import { useState } from "react";
import { FiChevronDown, FiChevronUp, FiX } from "react-icons/fi";
import { FilterSection } from "./FilterSection";
import type { ProductFilters } from "../../data/interfaces";
import { useProductFiltersData } from "../../hooks/useProductFiltersData";
import { LoadingSpinner } from "../UI/LoadingSpinner";

interface FilterSidebarProps {
  filters: ProductFilters;
  onFilterChange: React.Dispatch<React.SetStateAction<ProductFilters>>;
}

export const FilterSidebar = ({
  filters,
  onFilterChange,
}: FilterSidebarProps) => {
  const [expandedSections, setExpandedSections] = useState<
    Record<string, boolean>
  >({
    category: false,
    brand: false,
    color: false,
    size: false,
    price: false,
  });

  const toggleSection = (section: string) => {
    setExpandedSections((prev) => ({ ...prev, [section]: !prev[section] }));
  };

  const handleFilterSelect = <K extends keyof ProductFilters>(
    filterType: K,
    value: ProductFilters[K]
  ) => {
    onFilterChange((prev) => ({
      ...prev,
      [filterType]: value,
    }));
  };

  const handlePriceChange = (type: "minPrice" | "maxPrice", value: string) => {
    const numValue = value === "" ? undefined : parseFloat(value);
    onFilterChange({ ...filters, [type]: numValue });
  };

  const clearFilters = () => {
    onFilterChange({});
  };

  const activeFiltersCount = Object.values(filters).filter(
    (v) => v !== undefined
  ).length;

  const clearSingleFilter = <K extends keyof ProductFilters>(key: K) => {
    onFilterChange((prev) => ({
      ...prev,
      [key]: undefined,
    }));
  };

  const clearPrice = () => {
    onFilterChange((prev) => ({
      ...prev,
      minPrice: undefined,
      maxPrice: undefined,
    }));
  };

  const { categories, brands, colors, sizes, loading } =
    useProductFiltersData();

  if (loading) {
    return (
      <div className="bg-white rounded-xl shadow-sm border border-gray-200 p-6">
        <LoadingSpinner />
      </div>
    );
  }
  return (
    <div className="bg-white rounded-xl shadow-sm border border-gray-200 p-6 sticky top-6">
      <div className="flex items-center justify-between mb-6">
        <h2 className="text-xl font-bold text-gray-900">Filters</h2>
        {activeFiltersCount > 0 && (
          <button
            onClick={clearFilters}
            className="flex items-center gap-1 text-sm text-blue-600 hover:text-blue-700 font-medium transition-colors"
          >
            <FiX className="w-4 h-4" />
            Clear all ({activeFiltersCount})
          </button>
        )}
      </div>

      <div className="space-y-6">
        <FilterSection
          title="Category"
          options={categories}
          selectedId={filters.categoryId}
          onSelect={(id) => handleFilterSelect("categoryId", id)}
          onClear={() => clearSingleFilter("categoryId")}
          filterKey="category"
          expandedSections={expandedSections}
          toggleSection={(section) => toggleSection(section)}
        />

        <FilterSection
          title="Brand"
          options={brands}
          selectedId={filters.brandId}
          onSelect={(id) => handleFilterSelect("brandId", id)}
          onClear={() => clearSingleFilter("brandId")}
          filterKey="brand"
          expandedSections={expandedSections}
          toggleSection={(section) => toggleSection(section)}
        />

        <FilterSection
          title="Color"
          options={colors}
          selectedId={filters.colorId}
          onSelect={(id) => handleFilterSelect("colorId", id)}
          onClear={() => clearSingleFilter("colorId")}
          filterKey="color"
          expandedSections={expandedSections}
          toggleSection={(section) => toggleSection(section)}
        />

        <FilterSection
          title="Size"
          options={sizes}
          selectedId={filters.sizeId}
          onSelect={(id) => handleFilterSelect("sizeId", id)}
          onClear={() => clearSingleFilter("sizeId")}
          filterKey="size"
          expandedSections={expandedSections}
          toggleSection={(section) => toggleSection(section)}
        />

        <div className="border-b border-gray-200 pb-4">
          <button
            onClick={() => toggleSection("price")}
            className="flex items-center justify-between w-full text-left font-semibold text-gray-900 mb-3 hover:text-blue-600 transition-colors"
          >
            <span>Price Range</span>
            {expandedSections.price ? (
              <FiChevronUp className="w-5 h-5" />
            ) : (
              <FiChevronDown className="w-5 h-5" />
            )}
          </button>
          {(filters.minPrice !== undefined ||
            filters.maxPrice !== undefined) && (
            <button
              onClick={clearPrice}
              className="ml-auto flex items-center gap-1 text-xs text-blue-600 hover:text-blue-700 font-medium transition-colors"
            >
              <FiX className="w-4 h-4" />
              Clear filter
            </button>
          )}
          {expandedSections.price && (
            <div className="space-y-3">
              <div>
                <label className="block text-sm text-gray-600 mb-1">
                  Min Price
                </label>
                <input
                  type="number"
                  placeholder="0"
                  value={filters.minPrice || ""}
                  onChange={(e) =>
                    handlePriceChange("minPrice", e.target.value)
                  }
                  className="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent"
                  min="0"
                  step="0.01"
                />
              </div>
              <div>
                <label className="block text-sm text-gray-600 mb-1">
                  Max Price
                </label>
                <input
                  type="number"
                  placeholder="1000"
                  value={filters.maxPrice || ""}
                  onChange={(e) =>
                    handlePriceChange("maxPrice", e.target.value)
                  }
                  className="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent"
                  min="0"
                  step="0.01"
                />
              </div>
            </div>
          )}
        </div>
      </div>
    </div>
  );
};
