# Repository instructions

## Commands

Run npm commands from the repository root.

- Install dependencies: `npm install` (README setup), or `npm ci` for a lockfile-based install as used in Docker.
- Start the Vite development server: `npm start` or `npm run dev`.
- Build production assets into `dist`: `npm run build`.
- Serve the production build locally: `npm run preview` after building.
- Build and run the Docker image: `docker build -t octo-retro-rpg .`, then `docker run -d -p 8080:80 --name octo-retro-rpg octo-retro-rpg`. Open `http://localhost:8080`.

Validate gameplay changes in the browser: Arrow keys and WASD move/attack, collisions resolve combat without moving the player, coins update gold, potions heal up to 10 HP, collecting the last coin advances the floor, and Restart resets the game.

## Architecture

- The game is a browser-native ES module application built by Vite. `index.html` supplies the canvas, HUD, message area, and restart button, and loads `main.js`; `style.css` supplies the retro presentation.
- `main.js` owns DOM bindings, a single mutable `state` object, floor generation, input handling, combat, pickups, and canvas rendering. It initializes immediately with `initGame()`.
- The update flow is keyboard event -> `movePlayer(dx, dy)` -> state mutation -> `draw()`. Restart calls `initGame()`. Rendering is event-driven rather than an animation loop; `draw()` also synchronizes HP, gold, and floor DOM elements, while `setMessage()` updates the message separately.
- `canvas-confetti` provides the floor-clear effect. Docker builds the Vite output in a Node 22 stage and serves only `dist` with Nginx.

## Codebase conventions and invariants

- Keep the DOM IDs in `index.html` consistent with the lookups in `main.js`: `gameCanvas`, `hp`, `gold`, `floor`, `message`, and `restartBtn`.
- Entity positions are integer grid coordinates, not pixels. The board is 10 by 10; `TILE_SIZE` derives from the canvas width. Preserve the square canvas when changing dimensions, and convert coordinates to pixels only when drawing.
- Keep gameplay data in `state`: `player`, `gold`, `floor`, `gameOver`, `enemies`, `coins`, and nullable `potion`. `initGame()` replaces the whole state; `spawnFloor()` repopulates floor entities while retaining the player's position, HP, and accumulated gold.
- Use `randomEmptyCell()` for spawning so enemies, coins, potions, and the player do not overlap. Entity arrays contain coordinate objects; enemies additionally have HP.
- Movement and combat are turn-based. Bumping an enemy damages both participants by 1 and returns without moving, even after a kill. Enemies start with 2 HP and award 2 gold on defeat; coins award 5 gold; a potion restores 3 HP, capped at 10.
- Floor completion depends on collecting all coins, not defeating all enemies. A floor spawns `3 + state.floor` enemies, four coins, and one potion. Further input does nothing after game over until Restart.
- JavaScript uses single-quoted strings, semicolons, and two-space indentation; HTML and CSS also use two-space indentation.
- The repository's pre-tool hook in `.github\hooks\scripts\policy.ps1` denies `git push`; leave pushing to the user.
