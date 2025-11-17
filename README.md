# Math Hub — Local Site

This is a small static site about mathematics. Files are located in the project root.

How to use:

- Open `index.html` in your browser (double-click in File Explorer or use a simple static server).

What I added:
- `index.html` — homepage with embedded Desmos preview and quick links to services.
- `about.html` — description of the site.
- `services.html` — full services page with a larger Desmos embed and links to Education.com and MathIsFun.
- `contact.html` — simple contact form (mailto-based).
- `assets/styles.css` — styles for the site.
 - `assets/styles.css` — styles for the site.
 - `serve.ps1` — PowerShell helper to run a local preview server using Python (if installed).
 - `assets/favicon.svg` — simple favicon used by all pages.

Notes:
- Desmos embedding uses `https://www.desmos.com/calculator?embed`. If your browser or Desmos blocks embedding, use the external link on the Services page to open Desmos in a new tab.
- Education.com and MathIsFun are linked and open in new tabs; those sites may block being embedded.

Enjoy! Open `index.html` to preview the site locally.

Preview & package
------------------

Quick preview (PowerShell, recommended):

```powershell
# from the project folder c:\Users\acer\Downloads\GAMES
.\serve.ps1 -Port 8000
# then open http://localhost:8000 in your browser
```

If you prefer Python directly:

```powershell
# from the project folder
python -m http.server 8000
# or
py -m http.server 8000
```

Create a distributable ZIP (PowerShell):

```powershell
# from the project folder
Compress-Archive -Path * -DestinationPath ..\math-hub.zip -Force
# resulting file: c:\Users\acer\Downloads\math-hub.zip
```

Notes about packaging: the ZIP will include all files in the project folder. If you want the archive inside the same folder, change the destination path accordingly.