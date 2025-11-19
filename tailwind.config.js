/** @type {import('tailwindcss').Config} */
export default {
  content: [
    "./index.html",
    "./src/**/*.{js,ts,jsx,tsx}",
  ],
  theme: {
    extend: {
      colors: {
        "alcea-ruby": "#7d2431",
        "alcea-green": "#217045",
        "alcea-mustard": "#e1b321",
        "alcea-brown": "#a5630b",
        "alcea-teal": "#005567",
      },
    },
  },
  plugins: [],
}
