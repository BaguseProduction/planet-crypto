import type { Config } from 'tailwindcss'

const config: Config = {
  content: [
    './pages/**/*.{js,ts,jsx,tsx,mdx}',
    './components/**/*.{js,ts,jsx,tsx,mdx}',
    './app/**/*.{js,ts,jsx,tsx,mdx}',
    './src/**/*.{js,ts,jsx,tsx,mdx}',
  ],
  theme: {
    extend: {
      colors: {
        brand: {
          DEFAULT: '#00C853',
          dark: '#06250F',
          light: '#5DDFA0',
        },
        silver: {
          DEFAULT: '#A8ADB5',
          dark: '#7A7E82',
          light: '#D4D7DA',
        },
        discord: '#5865F2',
        surface: {
          DEFAULT: '#0A0A0A',
          card: '#121212',
          hover: '#1A1A1A',
        },
      },
    },
  },
  plugins: [],
}
export default config
