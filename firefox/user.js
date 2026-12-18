// --- Skip first-run onboarding ---
// Skip the "Welcome to Firefox" terms-of-use / preonboarding modal
user_pref("browser.preonboarding.enabled", false);
// Disable the about:welcome flow (import, theme, extensions, sync screens)
user_pref("browser.aboutwelcome.enabled", false);
// Mark the welcome flow as already seen
user_pref("trailhead.firstrun.didSeeAboutWelcome", true);
// Suppress welcome and what's-new pages on startup
user_pref("browser.startup.homepage_override.mstone", "ignore");

// --- Disable telemetry ---
// Don't send technical and interaction data to Mozilla
user_pref("datareporting.healthreport.uploadEnabled", false);
// Turn off data submission policy (also gates the terms-of-use modal)
user_pref("datareporting.policy.dataSubmissionEnabled", false);
