import React from 'react';
import { useCategories } from '../hooks/useCategories';

interface SubNavProps {
  selectedCategory: string;
  onCategoryClick: (categoryId: string) => void;
}

const SubNav: React.FC<SubNavProps> = ({ selectedCategory, onCategoryClick }) => {
  const { categories, loading } = useCategories();

  return (
    <div className="sticky top-20 z-40 bg-lual-off-white/95 backdrop-blur-md">
      <div className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        <div className="flex items-center space-x-3 overflow-x-auto py-4 scrollbar-hide snap-x snap-mandatory">
          {loading ? (
            <div className="flex space-x-3">
              {[1,2,3,4,5].map(i => (
                <div key={i} className="h-10 w-24 bg-lual-cream rounded-full animate-pulse" />
              ))}
            </div>
          ) : (
            <>
              <button
                onClick={() => onCategoryClick('all')}
                className={`px-6 py-2.5 rounded-full text-sm font-lual-body font-medium transition-all duration-200 flex-shrink-0 snap-start ${
                  selectedCategory === 'all'
                    ? 'bg-lual-green text-white shadow-lg transform scale-105'
                    : 'bg-lual-cream text-lual-green hover:bg-lual-mint hover:text-lual-green-dark hover:shadow-md'
                }`}
              >
                All Items
              </button>
              {categories.map((c) => (
                <button
                  key={c.id}
                  onClick={() => onCategoryClick(c.id)}
                  className={`px-6 py-2.5 rounded-full text-sm font-lual-body font-medium transition-all duration-200 flex items-center space-x-2 flex-shrink-0 snap-start ${
                    selectedCategory === c.id
                      ? 'bg-lual-green text-white shadow-lg transform scale-105'
                      : 'bg-lual-cream text-lual-green hover:bg-lual-mint hover:text-lual-green-dark hover:shadow-md'
                  }`}
                >
                  <span className="text-lg">{c.icon}</span>
                  <span>{c.name}</span>
                </button>
              ))}
            </>
          )}
        </div>
      </div>
    </div>
  );
};

export default SubNav;


