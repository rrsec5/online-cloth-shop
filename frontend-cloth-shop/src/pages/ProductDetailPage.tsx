import { useState, useEffect } from "react";
import { useParams, useNavigate } from "react-router-dom";
import {
  FiArrowLeft,
  FiEdit2,
  FiTrash2,
  FiShoppingBag,
  FiPackage,
} from "react-icons/fi";
import type { Product } from "../data/interfaces";
import { toast } from "sonner";
import { LoadingSpinner } from "../components/UI/LoadingSpinner";
import { handleApiError } from "../api/handleApiError";
import { productApi } from "../api/api";

export const ProductDetailPage = () => {
  const { id } = useParams<{ id: string }>();
  const navigate = useNavigate();
  const [product, setProduct] = useState<Product | null>(null);
  const [loading, setLoading] = useState(true);
  const [isEditing, setIsEditing] = useState(false);
  const [editValues, setEditValues] = useState({ price: 0, amount: 0 });
  const [isDeleting, setIsDeleting] = useState(false);

  useEffect(() => {
    if (id) {
      const fetchProduct = async () => {
        try {
          const data = await productApi.getProductById(Number(id));
          setProduct(data);
          setEditValues({ price: data.price, amount: data.amount });
        } catch (err) {
          handleApiError(err, "Failed to load product");
          navigate("/");
        } finally {
          setLoading(false);
        }
      };
      fetchProduct();
    }
  }, [id, navigate]);

  const handleUpdate = async () => {
    if (!product) return;

    try {
      const updated = await productApi.updateProduct(product.id, editValues);
      setProduct(updated);
      setIsEditing(false);
      toast.success("Product updated successfully");
    } catch (err) {
      handleApiError(err, "Failed to update product");
    }
  };

  const handleDelete = async () => {
    if (
      !product ||
      !window.confirm("Are you sure you want to delete this product?")
    )
      return;

    setIsDeleting(true);
    try {
      await productApi.deleteProduct(product.id);
      toast.success("Product deleted successfully");
      navigate("/");
    } catch (err) {
      handleApiError(err, "Failed to delete product");
      setIsDeleting(false);
    }
  };

  if (loading) {
    return <LoadingSpinner />;
  }

  if (!product) return null;

  return (
    <div className="min-h-screen bg-linear-to-br from-gray-50 to-blue-50">
      <div className="max-w-5xl mx-auto px-6 py-8">
        {/* Back Button */}
        <button
          onClick={() => navigate("/")}
          className="flex items-center gap-2 text-gray-600 hover:text-gray-900 mb-6 transition-colors"
        >
          <FiArrowLeft className="w-5 h-5" />
          Back to catalog
        </button>

        <div className="bg-white rounded-2xl shadow-lg overflow-hidden">
          <div className="grid md:grid-cols-2 gap-8 p-8">
            {/* Product Image Placeholder */}
            <div className="aspect-square bg-linear-to-br from-blue-100 to-indigo-200 rounded-xl flex items-center justify-center">
              <FiShoppingBag className="w-32 h-32 text-blue-500" />
            </div>

            {/* Product Info */}
            <div className="flex flex-col">
              <h1 className="text-3xl font-bold text-gray-900 mb-6">
                {product.name}
              </h1>

              <div className="space-y-4 flex-1">
                <InfoRow label="Category" value={product.category} />
                <InfoRow label="Brand" value={product.brand} />
                <InfoRow label="Color" value={product.color} />
                <InfoRow label="Size" value={product.size} />

                {isEditing ? (
                  <>
                    <div>
                      <label className="block text-sm font-medium text-gray-700 mb-2">
                        Price ($)
                      </label>
                      <input
                        type="number"
                        value={editValues.price}
                        onChange={(e) =>
                          setEditValues({
                            ...editValues,
                            price: parseFloat(e.target.value),
                          })
                        }
                        className="w-full px-4 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent"
                        step="0.01"
                        min="0"
                      />
                    </div>
                    <div>
                      <label className="block text-sm font-medium text-gray-700 mb-2">
                        Amount in Stock
                      </label>
                      <input
                        type="number"
                        value={editValues.amount}
                        onChange={(e) =>
                          setEditValues({
                            ...editValues,
                            amount: parseInt(e.target.value),
                          })
                        }
                        className="w-full px-4 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent"
                        min="0"
                      />
                    </div>
                  </>
                ) : (
                  <>
                    <div className="pt-4 border-t border-gray-200">
                      <p className="text-4xl font-bold text-blue-600">
                        ${product.price.toFixed(2)}
                      </p>
                    </div>
                    <div className="flex items-center gap-3 px-4 py-3 bg-gray-50 rounded-lg">
                      <FiPackage className="w-5 h-5 text-gray-600" />
                      <div>
                        <p className="text-sm text-gray-600">
                          Stock Availability
                        </p>
                        <p className="text-lg font-semibold text-gray-900">
                          {product.amount} units
                        </p>
                      </div>
                    </div>
                  </>
                )}
              </div>

              {/* Action Buttons */}
              <div className="flex gap-3 mt-6">
                {isEditing ? (
                  <>
                    <button
                      onClick={handleUpdate}
                      className="flex-1 bg-blue-600 hover:bg-blue-700 text-white py-3 rounded-xl font-medium transition-colors"
                    >
                      Save Changes
                    </button>
                    <button
                      onClick={() => {
                        setIsEditing(false);
                        setEditValues({
                          price: product.price,
                          amount: product.amount,
                        });
                      }}
                      className="flex-1 bg-gray-200 hover:bg-gray-300 text-gray-700 py-3 rounded-xl font-medium transition-colors"
                    >
                      Cancel
                    </button>
                  </>
                ) : (
                  <>
                    <button
                      onClick={() => setIsEditing(true)}
                      className="flex-1 flex items-center justify-center gap-2 bg-blue-600 hover:bg-blue-700 text-white py-3 rounded-xl font-medium transition-colors"
                    >
                      <FiEdit2 className="w-5 h-5" />
                      Edit
                    </button>
                    <button
                      onClick={handleDelete}
                      disabled={isDeleting}
                      className="flex-1 flex items-center justify-center gap-2 bg-red-600 hover:bg-red-700 text-white py-3 rounded-xl font-medium transition-colors disabled:opacity-50"
                    >
                      <FiTrash2 className="w-5 h-5" />
                      {isDeleting ? "Deleting..." : "Delete"}
                    </button>
                  </>
                )}
              </div>
            </div>
          </div>
        </div>
      </div>
    </div>
  );
};

const InfoRow = ({ label, value }: { label: string; value: string }) => (
  <div className="flex items-center justify-between py-3 border-b border-gray-100">
    <span className="text-gray-600 font-medium">{label}</span>
    <span className="text-gray-900 font-semibold">{value}</span>
  </div>
);
