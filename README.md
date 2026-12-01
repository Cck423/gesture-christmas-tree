# Gesture Christmas Tree

A single-folder, offline WebGL Christmas card with hand-gesture control. After you download the files, opening it through the local helper does **not** need the internet. Models and WASM are included.

## Quick start (Windows)

1. Keep this folder together (the `mediapipe` directory must sit next to the HTML).
2. Double-click `christmas-tree-start.bat`.
3. In the page that opens, tap **轻触打开**, then **开启手势** and allow the camera.

The helper starts a local server at `http://127.0.0.1:8765/christmas-tree-mobile.html`. Opening the HTML as a `file://` page will play the tree, but the browser will not allow the camera.

You can also run `python christmas-tree-serve.py` in this folder if you prefer.

## Gestures

- **Open palm** — scatter the tree into 3D particles. Move an open palm to orbit the camera.
- **Fist** — gather the particles back into the tree (can interrupt a scatter).
- **OK** (thumb tip to index tip, other fingers up) — clean view (hide typography and chrome). Another OK, or **显示文字**, restores them.

Without a camera, use the **打散 / 聚合** button for the same scatter and reassemble. Click, drag, and mute still work.

## Optional personalization

- Open with `?to=Name` to show a `To: Name` line (the name is only in the URL you open, not stored in this repo).
- Click the gold frame to hang a local photo. The image stays in the browser’s memory and is never uploaded.

## License

- This project’s own source (`christmas-tree-mobile.html`, `christmas-tree-start.bat`, `christmas-tree-serve.py`, and this README) is released under the MIT License. See `LICENSE`.
- The embedded *Great Vibes* font is under the SIL Open Font License. See `OFL.txt`.
- Hand tracking uses [MediaPipe](https://ai.google.dev/edge/mediapipe/solutions/guide) Tasks Vision (`@mediapipe/tasks-vision` 0.10.21) and the official float16 hand landmarker, vendored under `mediapipe/`. Those files keep their upstream licenses (Apache 2.0 for MediaPipe). See `mediapipe/VERSION.txt`.
