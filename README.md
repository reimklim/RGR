# NSTU 3D RGR

Workspace for the 3D graphics and animation course RGR (3ds Max 2009).

## Structure

- `РГР.pdf` - assignment sheet.
- `scene_build.ms` - MAXScript that builds the Kolobok scene, saves `scene_kolobok.max` and renders control frames.
- `log.txt`, `scene_kolobok.max`, `frame_*.png` - outputs produced by 3ds Max on Windows.

## Windows workflow

1. Clone the repository into `C:\work\`:

   ```
   git clone <repo-url> C:\work\rgr
   ```

2. In 3ds Max 2009 open MAXScript Listener (F11) and run:

   ```
   fileIn "C:\\work\\rgr\\scene_build.ms"
   ```

3. Commit and push the new `log.txt`, `scene_kolobok.max` and `frame_*.png`:

   ```
   cd C:\work\rgr
   git add .
   git commit -m "Run update"
   git push
   ```

## Mac workflow

```
git pull
```

then inspect `log.txt` and `frame_*.png`.
