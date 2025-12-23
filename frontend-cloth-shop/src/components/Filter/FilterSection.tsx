import { FiChevronDown, FiChevronUp, FiX } from "react-icons/fi";
import type { FilterOption } from "../../api/referenceApi";

interface FilterSectionProps {
  title: string;
  options: FilterOption[];
  selectedId?: number;
  onSelect: (id: number | undefined) => void;
  onClear?: () => void;
  filterKey: string;
  expandedSections: Record<string, boolean>;
  toggleSection: (section: string) => void;
}

export const FilterSection = ({
  title,
  options,
  selectedId,
  onSelect,
  onClear,
  filterKey,
  expandedSections,
  toggleSection,
}: FilterSectionProps) => (
  <div className="border-b border-gray-200 pb-4">
    <button
      onClick={() => toggleSection(filterKey)}
      className="flex items-center justify-between w-full text-left font-semibold text-gray-900 mb-3 hover:text-blue-600 transition-colors"
    >
      <span>{title}</span>

      {expandedSections[filterKey] ? (
        <FiChevronUp className="w-5 h-5" />
      ) : (
        <FiChevronDown className="w-5 h-5" />
      )}
    </button>
    {selectedId !== undefined && onClear && (
      <button
        onClick={onClear}
        className="ml-auto flex items-center gap-1 text-xs text-blue-600 hover:text-blue-700 font-medium transition-colors"
        title="Clear filter"
      >
        <FiX className="w-4 h-4" />
        Clear filter
      </button>
    )}
    {expandedSections[filterKey] && (
      <div className="space-y-2 max-h-60 overflow-y-auto">
        {options.map((option) => (
          <label
            key={option.id}
            className="flex items-center space-x-2 cursor-pointer hover:bg-gray-50 p-2 rounded-lg transition-colors"
          >
            <input
              type="radio"
              name={filterKey}
              checked={selectedId === option.id}
              onClick={() =>
                onSelect(selectedId === option.id ? undefined : option.id)
              }
              className="w-4 h-4 text-blue-600 focus:ring-blue-500"
            />
            <span className="text-sm text-gray-700">{option.name}</span>
          </label>
        ))}
      </div>
    )}
  </div>
);
