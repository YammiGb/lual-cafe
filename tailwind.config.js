/** @type {import('tailwindcss').Config} */
export default {
  content: ['./index.html', './src/**/*.{js,ts,jsx,tsx}'],
  theme: {
    extend: {
      colors: {
        lual: {
          green: '#22713D',
          'green-light': '#2D8F4F',
          'green-dark': '#1A5A2E',
          'green-accent': '#34A853',
          'off-white': '#FEFCF8',
          'warm-white': '#FDF9F3',
          'cream': '#F5F1E8',
          'sage': '#8FA68E',
          'forest': '#1B3B2A',
          'mint': '#A8D5BA'
        }
      },
      fontFamily: {
        'lual-brand': ['Playfair Display', 'serif'],
        'lual-subtitle': ['Crimson Text', 'serif'],
        'lual-body': ['Inter', 'system-ui', 'sans-serif'],
        'pretendard': ['Pretendard', 'system-ui', 'sans-serif'],
        'noto-kr': ['Noto Serif KR', 'serif']
      },
      animation: {
        'fade-in': 'fadeIn 0.5s ease-in-out',
        'slide-up': 'slideUp 0.4s ease-out',
        'bounce-gentle': 'bounceGentle 0.6s ease-out',
        'scale-in': 'scaleIn 0.3s ease-out'
      },
      keyframes: {
        fadeIn: {
          '0%': { opacity: '0' },
          '100%': { opacity: '1' }
        },
        slideUp: {
          '0%': { transform: 'translateY(20px)', opacity: '0' },
          '100%': { transform: 'translateY(0)', opacity: '1' }
        },
        bounceGentle: {
          '0%, 20%, 50%, 80%, 100%': { transform: 'translateY(0)' },
          '40%': { transform: 'translateY(-4px)' },
          '60%': { transform: 'translateY(-2px)' }
        },
        scaleIn: {
          '0%': { transform: 'scale(0.95)', opacity: '0' },
          '100%': { transform: 'scale(1)', opacity: '1' }
        }
      }
    },
  },
  plugins: [],
};