# My Week

Personal weekly schedule app: https://itzaymen.github.io/weekly-schedule/

- **Today**: tap "I'm up" and the day reschedules around when you actually got up. Lost time comes out of free time first, then lunch (down to 1 h), then the gym (down to 1 h, ending by 22:00 when possible), then work. Bedtime and the Friday mosque times never move. Work blocks have a focus timer.
- **History**: each day's wake-up time, hours worked, tasks ticked and free time used.
- **Weekly review**: totals against the plan, compared with the week before.

## Sync between devices (optional)

Without this, everything is saved on the device you use.

1. Create a free project at supabase.com.
2. In the project, open SQL Editor, paste `supabase.sql` and run it.
3. Authentication > URL Configuration: set Site URL to `https://itzaymen.github.io/weekly-schedule/`.
4. Project Settings > API: copy the Project URL and the `anon` public key into `config.js`.
5. In the app, tap the person icon (or "Sync" in the sidebar) and sign in with your email on each device.
