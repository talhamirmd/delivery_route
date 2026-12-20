# Delivery route planner

Put the day's deliveries on a map of Riyadh and it works out which van goes where.

Made with React, JavaScript, OpenStreetMap.

## Run it on localhost

Double-click `START.bat`. Your browser opens http://localhost:8001.
Keep the black window open while you use the app, and close it to stop.

There is nothing to install: the server is a small Windows PowerShell script (`server.ps1`).

## Change the look

The colours are in the list at the top of `css/theme.css`. Save the file and refresh the page.

## How it works

Click the map to add a delivery, drag one to move it, and press "Start the day" to watch the vans. It plans up to four vans and twenty deliveries.

- **The map** has 18,845 crossings, made from OpenStreetMap. Every piece of street has a length, a typical speed and the directions you may drive in.
- **The quickest way** between two stops comes from Dijkstra's algorithm, with a binary heap as its waiting line. One search through the whole map takes about 3 milliseconds.
- **The rounds** are a vehicle routing problem. Twenty stops have far too many possible orders to try them all, so the planner uses local search: move a stop, swap two, or turn a part of a round around, as long as the plan gets better. Then it shakes the plan up and tries again, 40 times, and keeps the best one.
- **How good is it?** For 253 small days, every possible plan was tried as well. The planner found the best one on 250 of them, and was at most 1.2% off on the other three. Open `tests/planner.html` to run this test again.
- **What it leaves out:** today's traffic, how much fits in a van, and customers who are only at home at certain times.

The test is at http://localhost:8001/tests/planner.html while the app runs.

## Licences

- **Map:** © OpenStreetMap contributors, Open Database License. See `js/LICENCE-map.txt`. Keep the line on the map.
- **React** (MIT) and **htm** (Apache 2.0): see `js/react/`. **Fonts** (SIL Open Font License): see `fonts/`.
