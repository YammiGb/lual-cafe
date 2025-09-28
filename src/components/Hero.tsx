import React from 'react';

const Hero: React.FC = () => {
  return (
    <section className="relative bg-gradient-to-br from-lual-off-white via-lual-warm-white to-lual-cream py-24 px-4">
      <div className="max-w-5xl mx-auto text-center">
        <div className="mb-8 animate-fade-in">
          <h1 className="text-6xl md:text-7xl font-lual-brand text-lual-green mb-4">
            LUA'L
          </h1>
          <p className="text-2xl md:text-3xl font-lual-subtitle text-lual-sage mb-6">
            cafe + bistro
          </p>
        </div>
        
        <div className="animate-slide-up">
          <h2 className="text-3xl md:text-4xl font-lual-body font-medium text-lual-green-dark mb-6">
            Fresh & Flavorful
          </h2>
          <p className="text-xl text-lual-sage mb-10 max-w-3xl mx-auto leading-relaxed">
            Experience the perfect blend of cafe culture and bistro dining. 
            From artisanal coffee to gourmet meals, we craft every moment with care.
          </p>
        </div>
        
        <div className="flex flex-col sm:flex-row justify-center gap-4 animate-scale-in">
          <a 
            href="#menu"
            className="bg-lual-green text-white px-10 py-4 rounded-full hover:bg-lual-green-dark transition-all duration-300 transform hover:scale-105 font-lual-body font-medium text-lg shadow-lg hover:shadow-xl"
          >
            Explore Menu
          </a>
          <a 
            href="#about"
            className="border-2 border-lual-green text-lual-green px-10 py-4 rounded-full hover:bg-lual-green hover:text-white transition-all duration-300 transform hover:scale-105 font-lual-body font-medium text-lg"
          >
            Our Story
          </a>
        </div>
      </div>
      
      {/* Decorative elements */}
      <div className="absolute top-10 left-10 w-20 h-20 bg-lual-mint/20 rounded-full animate-pulse"></div>
      <div className="absolute bottom-20 right-16 w-16 h-16 bg-lual-sage/20 rounded-full animate-pulse delay-1000"></div>
      <div className="absolute top-1/3 right-10 w-12 h-12 bg-lual-green/10 rounded-full animate-pulse delay-500"></div>
    </section>
  );
};

export default Hero;