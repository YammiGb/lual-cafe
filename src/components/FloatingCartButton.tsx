import React from 'react';
import { ShoppingCart } from 'lucide-react';

interface FloatingCartButtonProps {
  itemCount: number;
  onCartClick: () => void;
}

const FloatingCartButton: React.FC<FloatingCartButtonProps> = ({ itemCount, onCartClick }) => {
  if (itemCount === 0) return null;

  return (
    <button
      onClick={onCartClick}
      className="fixed bottom-6 right-6 bg-gradient-to-r from-lual-green to-lual-green-dark text-white p-5 rounded-full shadow-xl hover:shadow-2xl transition-all duration-300 transform hover:scale-110 z-40 md:hidden group"
    >
      <div className="relative">
        <ShoppingCart className="h-6 w-6 group-hover:scale-110 transition-transform duration-200" />
        <span className="absolute -top-2 -right-2 bg-lual-green-accent text-white text-xs rounded-full h-6 w-6 flex items-center justify-center font-lual-body font-bold shadow-lg animate-bounce-gentle">
          {itemCount}
        </span>
      </div>
    </button>
  );
};

export default FloatingCartButton;