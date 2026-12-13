# Connect Swift to Openstead Studio

Copy the **Project URL** and **publishable or anon key** from Studio’s Connect dialog. Use the project gateway URL, with no `/rest/v1` suffix. Keep service-role keys out of browser, mobile, and agent configurations.

Local preview gateway URLs only work on the Studio host. Use a host-side client during local development and a reachable HTTPS project URL for remote devices or deployed apps. Local browser apps may use loopback development origins.

Add the compatible `Supabase` library as a Swift Package dependency.

```swift
import Supabase

let client = SupabaseClient(supabaseURL: projectURL, supabaseKey: publishableKey)
```

Replace `example` in sample queries with a table your project exposes and permits through RLS.
