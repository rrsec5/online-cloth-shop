import { FiChevronDown, FiArrowUp, FiArrowDown } from "react-icons/fi";
import { useState, useRef, useEffect } from "react";
import type { PriceSort } from "../../data/interfaces";

interface SortDropdownProps {
  value: PriceSort;
  onChange: (value: PriceSort) => void;
}

export const SortDropdown = ({ value, onChange }: SortDropdownProps) => {
  const [open, setOpen] = useState(false);
  const ref = useRef<HTMLDivElement>(null);

  useEffect(() => {
    const handleClickOutside = (e: MouseEvent) => {
      if (ref.current && !ref.current.contains(e.target as Node)) {
        setOpen(false);
      }
    };
    document.addEventListener("mousedown", handleClickOutside);
    return () => document.removeEventListener("mousedown", handleClickOutside);
  }, []);

  const label =
    value === "asc"
      ? "Price: Low to High"
      : value === "desc"
      ? "Price: High to Low"
      : "Sort by price";

  return (
    <div ref={ref} className="relative">
      <button
        onClick={() => setOpen((p) => !p)}
        className="flex items-center gap-2 bg-white border border-gray-300 px-4 py-2 rounded-lg text-sm font-medium hover:bg-gray-50 transition"
      >
        {value === "asc" && <FiArrowUp />}
        {value === "desc" && <FiArrowDown />}
        {label}
        <FiChevronDown />
      </button>

      {open && (
        <div className="absolute right-0 mt-2 w-48 bg-white border border-gray-200 rounded-lg shadow-lg z-20">
          <button
            onClick={() => {
              onChange("asc");
              setOpen(false);
            }}
            className="w-full text-left px-4 py-2 text-sm hover:bg-gray-50"
          >
            <div className="flex items-center gap-2 whitespace-nowrap">
              <FiArrowUp /> Price: Low to High
            </div>
          </button>

          <button
            onClick={() => {
              onChange("desc");
              setOpen(false);
            }}
            className="w-full text-left px-4 py-2 text-sm hover:bg-gray-50"
          >
            <div className="flex items-center gap-2 whitespace-nowrap">
              <FiArrowDown /> Price: High to Low
            </div>
          </button>

          {value && (
            <button
              onClick={() => {
                onChange(undefined);
                setOpen(false);
              }}
              className="w-full text-left px-4 py-2 text-sm text-red-600 hover:bg-gray-50"
            >
              Clear sorting
            </button>
          )}
        </div>
      )}
    </div>
  );
};
