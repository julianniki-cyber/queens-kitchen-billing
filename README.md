# The Queen's Kitchen – Billing Portal

A billing system for one restaurant, all in one file (`index.html`). It needs no server, no install and no database.

## Run it in VS Code

1. Unzip this folder and open it in VS Code (**File → Open Folder…**).
2. Install the **Live Server** extension (by Ritwick Dey) from the Extensions panel.
3. Right-click `index.html` → **Open with Live Server**. The app opens at `http://127.0.0.1:5500`.

You can also just double-click `index.html` to open it in Chrome or Edge.

## Where your data is kept

- Bills, purchases, expenses, the menu and settings are saved in **this browser on this PC** (localStorage).
- Always use the **same browser and the same address**. Data saved while opened through Live Server (`127.0.0.1:5500`) is separate from data saved when you double-click the file.
- Clearing the browser's history or site data **deletes your bills**. Go to **Settings → Download backup** every day, and use **Restore from backup…** to bring the data back or move it to another PC.

## Printing

**Save & print** shows the bill. **Print** sends it to your printer. For an 80 mm thermal printer, choose that printer in the print dialog and set the margins to *None*. **Download** saves the bill as a small HTML file that prints as soon as you open it.

## Changing the menu

Use the **Menu** page in the app. To change the built-in card menu, edit the `CARD` list near the top of the `<script>` in `index.html`. Each dish is written as `Name:price`, and dishes are separated by `|`.

## Keyboard shortcuts (Billing page)

- `/` – search dishes. Press `Enter` to add the first match.
- `Ctrl + Enter` – save and print the bill.
