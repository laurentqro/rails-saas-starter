/** @type {import('tailwindcss').Config} */
export default {
  content: [
    './app/frontend/**/*.{js,svelte}',
    './app/views/**/*.{erb,html}',
    './app/helpers/**/*.rb',
  ],
  theme: {
    extend: {},
  },
  plugins: [],
}

