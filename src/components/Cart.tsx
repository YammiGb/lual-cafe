import React from 'react';
import { Trash2, Plus, Minus, ArrowLeft } from 'lucide-react';
import { CartItem } from '../types';

interface CartProps {
  cartItems: CartItem[];
  updateQuantity: (id: string, quantity: number) => void;
  removeFromCart: (id: string) => void;
  clearCart: () => void;
  getTotalPrice: () => number;
  onContinueShopping: () => void;
  onCheckout: () => void;
}

const Cart: React.FC<CartProps> = ({
  cartItems,
  updateQuantity,
  removeFromCart,
  clearCart,
  getTotalPrice,
  onContinueShopping,
  onCheckout
}) => {
  if (cartItems.length === 0) {
    return (
      <div className="max-w-4xl mx-auto px-4 py-12">
        <div className="text-center py-20">
          <div className="text-8xl mb-6 text-lual-sage">☕</div>
          <h2 className="text-3xl font-lual-brand text-lual-green-dark mb-4">Your cart is empty</h2>
          <p className="text-xl text-lual-sage mb-8 font-lual-body">Add some delicious items to get started!</p>
          <button
            onClick={onContinueShopping}
            className="bg-gradient-to-r from-lual-green to-lual-green-dark text-white px-8 py-4 rounded-full hover:from-lual-green-dark hover:to-lual-forest transition-all duration-300 transform hover:scale-105 font-lual-body font-medium text-lg shadow-lg hover:shadow-xl"
          >
            Browse Menu
          </button>
        </div>
      </div>
    );
  }

  return (
    <div className="max-w-4xl mx-auto px-4 py-8">
      <div className="flex items-center justify-between mb-8">
        <button
          onClick={onContinueShopping}
          className="flex items-center space-x-2 text-lual-sage hover:text-lual-green-dark transition-colors duration-200 font-lual-body"
        >
          <ArrowLeft className="h-5 w-5" />
          <span>Continue Shopping</span>
        </button>
        <h1 className="text-4xl font-lual-brand text-lual-green-dark">Your Cart</h1>
        <button
          onClick={clearCart}
          className="text-lual-sage hover:text-lual-green transition-colors duration-200 font-lual-body"
        >
          Clear All
        </button>
      </div>

      <div className="bg-lual-off-white rounded-2xl shadow-sm overflow-hidden mb-8 border border-lual-sage/20">
        {cartItems.map((item, index) => (
          <div key={item.id} className={`p-6 ${index !== cartItems.length - 1 ? 'border-b border-lual-sage/20' : ''}`}>
            <div className="flex items-center justify-between">
              <div className="flex-1">
                <h3 className="text-lg font-lual-body font-medium text-lual-green-dark mb-1">{item.name}</h3>
                {item.selectedVariation && (
                  <p className="text-sm text-lual-sage mb-1 font-lual-body">Size: {item.selectedVariation.name}</p>
                )}
                {item.selectedAddOns && item.selectedAddOns.length > 0 && (
                  <p className="text-sm text-lual-sage mb-1 font-lual-body">
                    Add-ons: {item.selectedAddOns.map(addOn => 
                      addOn.quantity && addOn.quantity > 1 
                        ? `${addOn.name} x${addOn.quantity}`
                        : addOn.name
                    ).join(', ')}
                  </p>
                )}
                <p className="text-lg font-lual-body font-semibold text-lual-green">₱{item.totalPrice} each</p>
              </div>
              
              <div className="flex items-center space-x-4 ml-4">
                <div className="flex items-center space-x-3 bg-lual-mint/30 rounded-full p-1 border border-lual-sage/30">
                  <button
                    onClick={() => updateQuantity(item.id, item.quantity - 1)}
                    className="p-2 hover:bg-lual-mint/50 rounded-full transition-colors duration-200"
                  >
                    <Minus className="h-4 w-4 text-lual-green" />
                  </button>
                  <span className="font-lual-body font-semibold text-lual-green-dark min-w-[32px] text-center">{item.quantity}</span>
                  <button
                    onClick={() => updateQuantity(item.id, item.quantity + 1)}
                    className="p-2 hover:bg-lual-mint/50 rounded-full transition-colors duration-200"
                  >
                    <Plus className="h-4 w-4 text-lual-green" />
                  </button>
                </div>
                
                <div className="text-right">
                  <p className="text-lg font-lual-body font-semibold text-lual-green-dark">₱{item.totalPrice * item.quantity}</p>
                </div>
                
                <button
                  onClick={() => removeFromCart(item.id)}
                  className="p-2 text-lual-sage hover:text-lual-green hover:bg-lual-cream rounded-full transition-all duration-200"
                >
                  <Trash2 className="h-4 w-4" />
                </button>
              </div>
            </div>
          </div>
        ))}
      </div>

      <div className="bg-lual-off-white rounded-2xl shadow-sm p-6 border border-lual-sage/20">
        <div className="flex items-center justify-between text-2xl font-lual-body font-semibold text-lual-green-dark mb-6">
          <span>Total:</span>
          <span className="text-lual-green">₱{(getTotalPrice() || 0).toFixed(2)}</span>
        </div>
        
        <button
          onClick={onCheckout}
          className="w-full bg-gradient-to-r from-lual-green to-lual-green-dark text-white py-4 rounded-xl hover:from-lual-green-dark hover:to-lual-forest transition-all duration-300 transform hover:scale-[1.02] font-lual-body font-medium text-lg shadow-lg hover:shadow-xl"
        >
          Proceed to Checkout
        </button>
      </div>
    </div>
  );
};

export default Cart;