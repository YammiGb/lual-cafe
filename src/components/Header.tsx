import React from 'react';
import { ShoppingCart } from 'lucide-react';
import { useSiteSettings } from '../hooks/useSiteSettings';

interface HeaderProps {
  cartItemsCount: number;
  onCartClick: () => void;
  onMenuClick: () => void;
}

const Header: React.FC<HeaderProps> = ({ cartItemsCount, onCartClick, onMenuClick }) => {
  const { siteSettings, loading } = useSiteSettings();

  return (
    <header className="sticky top-0 z-50 bg-lual-off-white/95 backdrop-blur-md border-b border-lual-sage shadow-sm">
      <div className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        <div className="flex items-center justify-between h-20">
          <button 
            onClick={onMenuClick}
            className="flex items-center space-x-4 text-lual-green hover:text-lual-green-dark transition-colors duration-200"
          >
            {loading ? (
              <div className="w-12 h-12 bg-lual-cream rounded-full animate-pulse" />
            ) : (
              <img 
                src="/logo.jpg" 
                alt={siteSettings?.site_name || "Lua'l Cafe + Bistro"}
                className="w-12 h-12 rounded-full object-cover ring-2 ring-lual-green/20"
                onError={(e) => {
                  e.currentTarget.src = "https://images.pexels.com/photos/302899/pexels-photo-302899.jpeg?auto=compress&cs=tinysrgb&w=300&h=300&fit=crop";
                }}
              />
            )}
            <div className="text-left">
              <h1 className="text-3xl font-lual-brand text-lual-green">
                {loading ? (
                  <div className="w-32 h-8 bg-lual-cream rounded animate-pulse" />
                ) : (
                  "LUA'L"
                )}
              </h1>
              <p className="text-sm font-lual-subtitle text-lual-sage -mt-1">
                {loading ? (
                  <div className="w-20 h-4 bg-lual-cream rounded animate-pulse" />
                ) : (
                  "cafe + bistro"
                )}
              </p>
            </div>
          </button>

          <div className="flex items-center space-x-4">
            <div className="hidden sm:block text-center">
              <p className="text-sm font-lual-body font-medium text-lual-sage">OPEN DAILY</p>
              <p className="text-xs font-lual-body text-lual-sage">8:00 AM - 10:00 PM</p>
            </div>
            <button 
              onClick={onCartClick}
              className="relative p-3 text-lual-green hover:text-lual-green-dark hover:bg-lual-cream rounded-full transition-all duration-200 group"
            >
              <ShoppingCart className="h-6 w-6 group-hover:scale-110 transition-transform duration-200" />
              {cartItemsCount > 0 && (
                <span className="absolute -top-1 -right-1 bg-lual-green text-white text-xs rounded-full h-6 w-6 flex items-center justify-center animate-bounce-gentle font-medium">
                  {cartItemsCount}
                </span>
              )}
            </button>
          </div>
        </div>
      </div>
    </header>
  );
};

export default Header;