# Daily Habit Dashboard

A static website (no build step) with email login. Data is stored in Supabase (free tier), so it syncs between your PC and phone.

## 1. Create the database (5 minutes)
1. Sign up at https://supabase.com and create a new project.
2. Open **SQL Editor**, paste everything from `schema.sql`, and click **Run**.
3. Open **Project Settings > API**. Copy the **Project URL** and the **anon public** key.
4. Open `index.html` and replace `YOUR_SUPABASE_URL` and `YOUR_SUPABASE_ANON_KEY` near the bottom of the file. The anon key is safe to publish because row-level security limits each user to their own data.

## 2. Deploy to Vercel
- Easiest: put this folder in a GitHub repo, then in Vercel choose **Add New > Project**, import the repo, set Framework Preset to **Other**, and deploy.
- Or from a terminal inside this folder: `npx vercel --prod`.

## 3. Allow your site for login emails
In Supabase go to **Authentication > URL Configuration**:
- Set **Site URL** to your Vercel address, for example `https://your-app.vercel.app`.
- Add the same address under **Redirect URLs**.

By default, new accounts must confirm their email. To skip that, turn off **Confirm email** under **Authentication > Providers > Email**.

## Using it
- Sign in on your PC or phone with the same email.
- On a phone, open the site and choose **Add to Home Screen** to use it like an app.
- Tracking starts the day you add a task. Use **Add task** any time; new tasks count in your overall progress from their start day.
