import type { Config } from "tailwindcss";

const config: Config = {
  content: [
    "./src/pages/**/*.{js,ts,jsx,tsx,mdx}",
    "./src/components/**/*.{js,ts,jsx,tsx,mdx}",
    "./src/app/**/*.{js,ts,jsx,tsx,mdx}",
  ],
  theme: {
    extend: {
      colors: {
        vexa: {
          // Luxury Base & Surfaces
          alabaster: "#FAFAFA",
          pearl: "#F4F4F6",
          charcoal: "#121212",
          surface: "#FFFFFF",
          border: "#EAEAEA",
          
          // Official Champagne Gold Accent (#C5A059 & variants)
          gold: {
            50: "#FAF7EE",
            100: "#F4EED8",
            200: "#EADBBA",
            300: "#D8C18B",
            400: "#C5A059", // Primary Champagne Gold
            500: "#B88E3E",
            600: "#A57F38",
            700: "#8E6924",
            800: "#6B4E18",
            900: "#49340E",
          },
          
          // Vibrant Pastel UI Badges & Flash Elements
          coral: {
            DEFAULT: "#FF6B6B",
            light: "#FFF0F0",
            dark: "#E05353",
          },
          mint: {
            DEFAULT: "#10B981",
            light: "#ECFDF5",
            dark: "#059669",
          },
          lavender: {
            DEFAULT: "#8B5CF6",
            light: "#F5F3FF",
            dark: "#7C3AED",
          },
          amber: {
            DEFAULT: "#F59E0B",
            light: "#FFFBEB",
            dark: "#D97706",
          },
          sky: {
            DEFAULT: "#0EA5E9",
            light: "#F0F9FF",
            dark: "#0284C7",
          }
        },
      },
      fontFamily: {
        sans: [
          "-apple-system",
          "BlinkMacSystemFont",
          "Segoe UI",
          "Roboto",
          "Helvetica Neue",
          "sans-serif",
        ],
        serif: ["Didot", "Cinzel", "Playfair Display", "serif"],
      },
      boxShadow: {
        luxury: "0 10px 30px -10px rgba(197, 160, 89, 0.15)",
        "luxury-lg": "0 20px 40px -15px rgba(18, 18, 18, 0.08)",
        card: "0 2px 12px 0 rgba(0, 0, 0, 0.04)",
        "gold-glow": "0 0 25px rgba(197, 160, 89, 0.35)",
      },
      animation: {
        "pulse-slow": "pulse 3s cubic-bezier(0.4, 0, 0.6, 1) infinite",
        "shimmer": "shimmer 2s infinite linear",
      },
      keyframes: {
        shimmer: {
          "0%": { transform: "translateX(-100%)" },
          "100%": { transform: "translateX(100%)" },
        },
      },
    },
  },
  plugins: [],
};

export default config;
