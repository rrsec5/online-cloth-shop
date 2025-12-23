import { useEffect, useState } from "react";
import { referenceApi, type FilterOption } from "../api/referenceApi";

export const useProductFiltersData = () => {
  const [categories, setCategories] = useState<FilterOption[]>([]);
  const [brands, setBrands] = useState<FilterOption[]>([]);
  const [colors, setColors] = useState<FilterOption[]>([]);
  const [sizes, setSizes] = useState<FilterOption[]>([]);
  const [loading, setLoading] = useState(true);

  useEffect(() => {
    Promise.all([
      referenceApi.getCategories(),
      referenceApi.getBrands(),
      referenceApi.getColors(),
      referenceApi.getSizes(),
    ])
      .then(([categories, brands, colors, sizes]) => {
        setCategories(categories);
        setBrands(brands);
        setColors(colors);
        setSizes(sizes);
      })
      .finally(() => setLoading(false));
  }, []);

  return {
    categories,
    brands,
    colors,
    sizes,
    loading,
  };
};
