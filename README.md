# The Queen's Kitchen – Billing Portal

A restaurant billing system in a single file (`index.html`). It needs no server, no internet and no database.

## Install as an app on a Windows PC (recommended)

1. Unzip this folder anywhere, for example to the Desktop.
2. Double-click **`Install.bat`**.
   - If Windows shows "Windows protected your PC", click **More info → Run anyway**.
3. A **Queen's Kitchen Billing** icon appears on the Desktop and in the Start menu. Right-click it and choose **Pin to taskbar**.

The app opens in its own window with its own icon. Behind the scenes it uses Microsoft Edge, which comes with Windows. No admin rights are needed.

- **Installed to:** `%LOCALAPPDATA%\QueensKitchen`. After installing, you can delete the unzipped folder.
- **Updating:** unzip the new version and run `Install.bat` again. Your bills stay.
- **Removing:** run `Uninstall.bat`. It removes the shortcuts but keeps your data.

## Where your data is kept

- Bills, purchases, expenses, the menu and settings are saved **on this PC** in `%LOCALAPPDATA%\QueensKitchen\data`. Clearing Edge's normal browsing history does not touch it.
- It is **not** shared between PCs. Every PC that runs the app has its own separate bills.
- Go to **Settings → Download backup** every day and keep the file on a pen drive or Google Drive. **Restore from backup…** brings the data back, or moves it to a new PC.

## Loyalty program

- The customer's **10-digit mobile number is their membership number**. Type it in the *Mobile / member no.* box on any bill. A new number is enrolled automatically, and a returning member's name fills in by itself.
- Members earn **5% of every bill** as reward, on any amount. A ₹500 bill earns ₹25; a ₹160 bill earns ₹8. You can change the percentage in **Settings**.
- To use the credit, click **Redeem** in the yellow member box. It comes off the bill.
- Earnings and the new balance are printed on the bill.
- Voiding a bill takes back what it earned and gives back what it redeemed. Credit (unpaid) bills earn only once they are marked paid.
- The **Members** page lists everyone with visits, spend and balance. It lets you correct a balance (with a reason) and export a CSV.

## WhatsApp

Open the **WhatsApp** page and choose how messages go out:

- **Manual (free):** after each member's bill, a green **Send on WhatsApp** button opens WhatsApp (Desktop or Web) on this PC with the message ready. The cashier presses send. This uses the restaurant's own WhatsApp number.
- **Automatic (API):** messages go out by themselves as soon as a bill is saved, through **AiSensy** (enter your AiSensy API key) or directly through Meta's WhatsApp Cloud API. With AiSensy: create each template in AiSensy with the app's **Copy for Meta / AiSensy** text, create an **API Campaign** with the same name for each one and set it **Live**, then paste the key from **Developer → API Campaign key**. The steps are on the WhatsApp page. Charges are per message.

How it works:
- In the yellow member box, tick **Customer agrees to WhatsApp messages** once (ask them). It is remembered. Nothing is ever sent to customers who have not agreed.
- **New member** → the "Welcome" template. **Every later bill** → the "Bill & points" template. Change which template goes out under *Automatic messages*.
- **Templates:** write messages using fields like {name}, {total} and {balance}. **Copy for Meta** gives the text to paste into WhatsApp Manager when you create the template there. The template name and language must match.
- **Send offer to members:** send an offer template to all members who agreed, or only to lapsed customers, members with a balance, or the top 50 spenders.
- **Message log:** shows everything sent or failed, with the reason and a Retry button.
- The access token is stored only on this PC and is **not** included in backups.

### Bill as a picture (AiSensy)

The **Bill with picture** template sends the bill as an image (black Queen's Kitchen logo, items, total, loyalty) with the message text under it. WhatsApp needs a web link to the picture, so the app uploads each bill picture to the restaurant's Firebase Storage first.

1. **Firebase:** upgrade the project to the **Blaze** plan (needs a card; set a budget alert). Then **Storage → Get started** (production mode), open **Rules**, paste the contents of `storage.rules` and **Publish** (allow the Firestore permission it asks for).
2. **AiSensy:** create template `bill_image` (Utility, English) with **Header: Image** and the body from **Copy for Meta / AiSensy**. When approved, create the API campaign `bill_image` and set it **Live**.
3. **App:** WhatsApp page → *After every bill of a member* → **Bill with picture**, then **Send test**. The device must be signed in (Firebase) for pictures to upload.

## Pre-booking

The **Pre-booking** page (next to Bills) takes advance orders, for example Christmas bucket biryani.

- Fill in the customer, order, quantity, date, time, pickup or delivery, total and advance. The balance is worked out for you.
- The **booking pass** (red festive card with the black Queen's Kitchen logo) fills in live as you type. Change the heading, place line and greeting for other festivals.
- **Save booking** keeps it in the list (synced to every signed-in device). Booking numbers go PB-001, PB-002… The list shows how many of each item are booked, so the kitchen knows what to prepare.
- **Send on WhatsApp** copies the pass and opens the customer's chat with the details typed; paste the image and press Send (free). **Copy image** and **Download** are there too.
- Set **Status** to Delivered when handed over, or Cancelled to keep a record without counting it.

## Ideas & Planner

The **Planner** page (next to Settings) has two parts:

- **Ideas:** type an idea, pick a category (Menu, Offer, Marketing, Kitchen, Staff, Other) and press **Add**. Press **Plan** on an idea to give it a date; it then shows as *Planned* with that date.
- **Planner:** a month calendar. Dots show the days that have plans (red = overdue, green = done). Click a day to see its plans and add new ones, with an optional time. Tick a plan when it is done. **Overdue** and **Coming up** (next 30 days) are listed below the calendar.
- **Notepad:** below Ideas is a free notepad for rough notes. It saves by itself as you type ("Saved" shows the time).
- The **Planner** tab shows a yellow number when plans are due today or overdue.
- Ideas, plans and the notepad are included in **Download backup**.

## On a phone or tablet

- **App icon:** on Android (Chrome), open the site and tap **Settings → Install app**, or the browser menu (⋮) → **Add to Home screen**. On iPhone, open it in **Safari** → **Share** → **Add to Home Screen**. The icon opens the app full-screen, and it still opens without internet.
- Tap the page name at the top (e.g. **Billing ☰**) to see all pages.
- On **Billing**, the categories and search stay at the top while you scroll. Tap dishes, then tap the red **View bill** bar to see the bill, take payment and print. **← Add dishes** (or the phone's back button) goes back to the dishes.

## Same data on PC and phone (Firebase)

Without this, every browser keeps its own separate data. With it, every device that signs in shares the same bills, members and plans, live.

One-time setup (about 10 minutes, free):

1. Go to https://console.firebase.google.com, **Add project** (you can turn Google Analytics off).
2. **Build → Firestore Database → Create database**. Pick location **asia-south1 (Mumbai)** and **production mode**.
3. **Firestore Database → Rules**: replace everything with the contents of `firestore.rules` from this folder, then **Publish**.
4. **Build → Authentication → Get started → Email/Password → Enable**. Then **Users → Add user** with the restaurant's email and a strong password. Copy the new user's **User UID**.
5. **Firestore Database → Data → Start collection** named `staff`. Use the User UID as the **Document ID**, add any field (e.g. `role` = `staff`), Save. Repeat for each extra login.
6. **Project settings (gear) → General → Your apps → Web (</>)**, register the app, and copy the `firebaseConfig` values into `FB_CONFIG` near the bottom of `index.html`.

Then open the app on each device and sign in once. The first device that signs in offers to upload the data already saved in its browser.

- If the internet drops, keep billing: changes are kept on the device and sent when it is back online.
- The config values in `index.html` are public by design; the rules only let users in `staff` read or write.
- The free plan allows 50,000 reads a day. Each device that opens the app reads the last 120 days of bills. If you have many bills or many devices, switch the project to the **Blaze** plan and set a small budget alert; the cost for one restaurant is usually a few rupees a month.

## Printing

**Save & print** shows the bill. **Print** sends it to your printer. For an 80 mm thermal printer, pick that printer in the print dialog and set the margins to *None*.

## Open it in VS Code (for developers)

Open this folder in VS Code, install the **Live Server** extension, then right-click `index.html` → **Open with Live Server**.
Data saved this way is separate from the data in the installed app.

## Changing the menu

Use the **Menu** page in the app. To change the built-in card menu, edit the `CARD` list near the top of the `<script>` in `index.html`. Each dish is written as `Name:price`, and dishes are separated by `|`.

## Keyboard shortcuts (Billing page)

- `/` – search dishes. Press `Enter` to add the first match.
- `Ctrl + Enter` – save and print the bill.
