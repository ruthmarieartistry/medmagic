# MedMAGIC Embed Instructions for Zoho Creator

## Option 1: iFrame Embed (Recommended for Zoho Creator)

### Step 1: Host the MedMAGIC App
First, you need to host the built app files. You have several options:

1. **Upload to Zoho Creator Static Resources** (if supported)
2. **Use a web hosting service** (Netlify, Vercel, GitHub Pages, etc.)
3. **Use your own web server**

The files you need to upload are in the `dist/` folder:
- `index.html` (or `embed.html`)
- `assets/` folder (contains CSS and JS files)
- `public/` folder (contains logo images)

### Step 2: Add iFrame to Zoho Creator Page

Once hosted, add this HTML code to your Zoho Creator page:

```html
<iframe
  src="https://YOUR-DOMAIN.com/medsafe-app/"
  width="100%"
  height="1200px"
  frameborder="0"
  style="border: none; min-height: 1200px;"
  title="MedMAGIC Medication Safety Tool">
</iframe>
```

**Adjust the following:**
- Replace `YOUR-DOMAIN.com/medsafe-app/` with your actual hosted URL
- Adjust `height` as needed (1200px is a good starting point)

### Step 3: Responsive iFrame (Optional Enhancement)

For better mobile responsiveness, wrap the iframe in a responsive container:

```html
<div style="position: relative; width: 100%; padding-bottom: 75%; overflow: hidden;">
  <iframe
    src="https://YOUR-DOMAIN.com/medsafe-app/"
    style="position: absolute; top: 0; left: 0; width: 100%; height: 100%; border: none;"
    title="MedMAGIC Medication Safety Tool">
  </iframe>
</div>
```

---

## Option 2: Direct Embed (Advanced - May Not Work in Zoho Creator)

If Zoho Creator allows custom HTML/CSS/JS, you can embed directly:

```html
<!-- CSS -->
<link rel="stylesheet" href="https://YOUR-DOMAIN.com/medsafe-app/assets/index-BAm7xJls.css">

<!-- Container -->
<div id="root"></div>

<!-- JavaScript -->
<script type="module" src="https://YOUR-DOMAIN.com/medsafe-app/assets/index-DKEuLNob.js"></script>
```

**Note:** This method requires that Zoho Creator allows:
- External CSS files
- ES6 modules
- Custom div containers

---

## Option 3: Quick Hosting with Netlify (Free)

### Step-by-step:

1. **Install Netlify CLI** (if not already installed):
   ```bash
   npm install -g netlify-cli
   ```

2. **Deploy from the project folder**:
   ```bash
   netlify deploy --dir=dist --prod
   ```

3. **Follow the prompts**:
   - Authorize Netlify
   - Create a new site or link to existing
   - Note the deployed URL

4. **Use the URL in your iFrame**:
   ```html
   <iframe src="https://your-site-name.netlify.app" ...></iframe>
   ```

---

## Option 4: Quick Hosting with Vercel (Free)

### Step-by-step:

1. **Install Vercel CLI** (if not already installed):
   ```bash
   npm install -g vercel
   ```

2. **Deploy from the project folder**:
   ```bash
   vercel --prod
   ```

3. **Follow the prompts and note the deployed URL**

4. **Use the URL in your iFrame**

---

## Testing Your Embed

After embedding, test:
- ✅ Search functionality works
- ✅ Medication details display correctly
- ✅ Responsive design on mobile/tablet
- ✅ Logo images load properly
- ✅ Colors and styling appear correctly

---

## Troubleshooting

### Images Not Showing
If logos don't appear, ensure:
1. The `public/` folder is uploaded to your hosting
2. The paths are correct (they should be at `/alcea-logo.png` and `/medmagic-logo.png`)

### Styling Issues
- Make sure the CSS file path is correct
- Check browser console for any 404 errors

### Height Issues
- Adjust the iframe `height` value
- Consider using the responsive wrapper method

### CORS Issues
- Ensure your hosting allows cross-origin requests
- Some hosting platforms need CORS configuration

---

## Security Considerations

- The app runs entirely client-side (no server needed)
- No user data is transmitted
- All medication data is loaded from the JSON file
- Safe to embed in any page

---

## Customization

If you need to customize the app before embedding:
1. Modify `src/App.jsx` for functionality changes
2. Modify `src/index.css` or Tailwind classes for styling
3. Run `npm run build` to rebuild
4. Re-upload the `dist/` folder to your hosting

---

## Need Help?

Contact: RME 2025
