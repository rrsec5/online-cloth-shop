import { useNavigate } from "react-router-dom";
import { useForm } from "react-hook-form";
import { FiArrowLeft, FiSave } from "react-icons/fi";
import { productApi } from "../api/api";
import { toast } from "sonner";
import { handleApiError } from "../api/handleApiError";
import type { CreateProductRequest } from "../data/interfaces";
import { useProductFiltersData } from "../hooks/useProductFiltersData";
import { LoadingSpinner } from "../components/UI/LoadingSpinner";

export const CreateProductPage = () => {
  const navigate = useNavigate();
  const {
    register,
    handleSubmit,
    formState: { errors, isSubmitting },
    watch,
  } = useForm<CreateProductRequest>({
    mode: "onChange",
  });

  const onSubmit = async (data: CreateProductRequest) => {
    try {
      await productApi.createProduct(data);
      toast.success("Product created successfully");
      navigate("/");
    } catch (err) {
      handleApiError(err, "Failed to create product");
    }
  };

  const categoryValue = watch("categoryId");
  const brandValue = watch("brandId");
  const colorValue = watch("colorId");
  const sizeValue = watch("sizeId");
  const priceValue = watch("price");
  const amountValue = watch("amount");

  const { categories, brands, colors, sizes, loading } =
    useProductFiltersData();
  console.log(categories);
  if (loading) {
    return (
      <div className="bg-white rounded-xl shadow-sm border border-gray-200 p-6">
        <LoadingSpinner />
      </div>
    );
  }

  return (
    <div className="min-h-screen bg-linear-to-br from-gray-50 to-blue-50">
      <div className="max-w-3xl mx-auto px-6 py-8">
        {/* Back Button */}
        <button
          onClick={() => navigate("/")}
          className="flex items-center gap-2 text-gray-600 hover:text-gray-900 mb-6 transition-colors"
        >
          <FiArrowLeft className="w-5 h-5" />
          Back to catalog
        </button>

        <div className="bg-white rounded-2xl shadow-lg p-8">
          <h1 className="text-3xl font-bold text-gray-900 mb-2">
            Create New Product
          </h1>
          <p className="text-gray-600 mb-8">
            Fill in the details to add a new product to your catalog
          </p>

          <form onSubmit={handleSubmit(onSubmit)} className="space-y-6">
            {/* Category and Brand */}
            <div className="grid md:grid-cols-2 gap-6">
              <div>
                <label className="block text-sm font-medium text-gray-700 mb-2">
                  Category{" "}
                  {!categoryValue && <span className="text-red-500">*</span>}
                </label>
                <select
                  {...register("categoryId", {
                    required: "Category is required",
                    valueAsNumber: true,
                  })}
                  className={`w-full px-4 py-3 border rounded-xl focus:ring-2 focus:ring-blue-500 focus:border-transparent transition-all ${
                    errors.categoryId ? "border-red-500" : "border-gray-300"
                  }`}
                >
                  <option value="" hidden>
                    Select category
                  </option>
                  {categories.map((cat) => (
                    <option key={cat.id} value={cat.id}>
                      {cat.name}
                    </option>
                  ))}
                </select>
                {errors.categoryId && (
                  <p className="mt-1 text-sm text-red-500">
                    {errors.categoryId.message}
                  </p>
                )}
              </div>

              <div>
                <label className="block text-sm font-medium text-gray-700 mb-2">
                  Brand {!brandValue && <span className="text-red-500">*</span>}
                </label>
                <select
                  {...register("brandId", {
                    required: "Brand is required",
                    valueAsNumber: true,
                  })}
                  className={`w-full px-4 py-3 border rounded-xl focus:ring-2 focus:ring-blue-500 focus:border-transparent transition-all ${
                    errors.brandId ? "border-red-500" : "border-gray-300"
                  }`}
                >
                  <option value="" hidden>
                    Select brand
                  </option>
                  {brands.map((brand) => (
                    <option key={brand.id} value={brand.id}>
                      {brand.name}
                    </option>
                  ))}
                </select>
                {errors.brandId && (
                  <p className="mt-1 text-sm text-red-500">
                    {errors.brandId.message}
                  </p>
                )}
              </div>
            </div>

            {/* Color and Size */}
            <div className="grid md:grid-cols-2 gap-6">
              <div>
                <label className="block text-sm font-medium text-gray-700 mb-2">
                  Color {!colorValue && <span className="text-red-500">*</span>}
                </label>
                <select
                  {...register("colorId", {
                    required: "Color is required",
                    valueAsNumber: true,
                  })}
                  className={`w-full px-4 py-3 border rounded-xl focus:ring-2 focus:ring-blue-500 focus:border-transparent transition-all ${
                    errors.colorId ? "border-red-500" : "border-gray-300"
                  }`}
                >
                  <option value="" hidden>
                    Select color
                  </option>
                  {colors.map((color) => (
                    <option key={color.id} value={color.id}>
                      {color.name}
                    </option>
                  ))}
                </select>
                {errors.colorId && (
                  <p className="mt-1 text-sm text-red-500">
                    {errors.colorId.message}
                  </p>
                )}
              </div>

              <div>
                <label className="block text-sm font-medium text-gray-700 mb-2">
                  Size {!sizeValue && <span className="text-red-500">*</span>}
                </label>
                <select
                  {...register("sizeId", {
                    required: "Size is required",
                    valueAsNumber: true,
                  })}
                  className={`w-full px-4 py-3 border rounded-xl focus:ring-2 focus:ring-blue-500 focus:border-transparent transition-all ${
                    errors.sizeId ? "border-red-500" : "border-gray-300"
                  }`}
                >
                  <option value="" hidden>
                    Select size
                  </option>
                  {sizes.map((size) => (
                    <option key={size.id} value={size.id}>
                      {size.name}
                    </option>
                  ))}
                </select>
                {errors.sizeId && (
                  <p className="mt-1 text-sm text-red-500">
                    {errors.sizeId.message}
                  </p>
                )}
              </div>
            </div>

            {/* Price and Amount */}
            <div className="grid md:grid-cols-2 gap-6">
              <div>
                <label className="block text-sm font-medium text-gray-700 mb-2">
                  Price ($){" "}
                  {!priceValue && <span className="text-red-500">*</span>}
                </label>
                <input
                  type="number"
                  step="0.01"
                  {...register("price", {
                    required: "Price is required",
                    valueAsNumber: true,
                    min: {
                      value: 0.01,
                      message: "Price must be greater than 0",
                    },
                  })}
                  className={`w-full px-4 py-3 border rounded-xl focus:ring-2 focus:ring-blue-500 focus:border-transparent transition-all ${
                    errors.price ? "border-red-500" : "border-gray-300"
                  }`}
                  placeholder="0.00"
                />
                {errors.price && (
                  <p className="mt-1 text-sm text-red-500">
                    {errors.price.message}
                  </p>
                )}
              </div>

              <div>
                <label className="block text-sm font-medium text-gray-700 mb-2">
                  Amount in Stock{" "}
                  {!amountValue && <span className="text-red-500">*</span>}
                </label>
                <input
                  type="number"
                  step={1}
                  {...register("amount", {
                    required: "Amount is required",
                    min: { value: 0, message: "Amount must be non-negative" },
                    pattern: {
                      value: /^[1-9]\d*$/,
                      message: "Only positive integers",
                    },
                  })}
                  className={`w-full px-4 py-3 border rounded-xl focus:ring-2 focus:ring-blue-500 focus:border-transparent transition-all ${
                    errors.amount ? "border-red-500" : "border-gray-300"
                  }`}
                  placeholder="0"
                />
                {errors.amount && (
                  <p className="mt-1 text-sm text-red-500">
                    {errors.amount.message}
                  </p>
                )}
              </div>
            </div>

            {/* Submit Buttons */}
            <div className="flex gap-4 pt-4">
              <button
                type="submit"
                disabled={isSubmitting}
                className="flex-1 flex items-center justify-center gap-2 bg-blue-600 hover:bg-blue-700 text-white py-3 rounded-xl font-medium transition-all disabled:opacity-50 disabled:cursor-not-allowed shadow-lg hover:shadow-xl"
              >
                <FiSave className="w-5 h-5" />
                {isSubmitting ? "Creating..." : "Create Product"}
              </button>

              <button
                type="button"
                onClick={() => navigate("/")}
                className="flex-1 bg-gray-200 hover:bg-gray-300 text-gray-700 py-3 rounded-xl font-medium transition-colors"
              >
                Cancel
              </button>
            </div>
          </form>
        </div>
      </div>
    </div>
  );
};
