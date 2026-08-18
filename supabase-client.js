/* ==========================================================================
   Supabase Client Configuration for Developer Portfolio
   ========================================================================== */

// Configurable Supabase credentials
// Replace window.SUPABASE_URL and window.SUPABASE_ANON_KEY with your actual Supabase credentials
window.SUPABASE_URL = window.SUPABASE_URL || "YOUR_SUPABASE_URL_HERE";
window.SUPABASE_ANON_KEY = window.SUPABASE_ANON_KEY || "YOUR_SUPABASE_ANON_KEY_HERE";

// Initialize client if library is available
let supabaseClient = null;

function getSupabaseClient() {
  if (!supabaseClient && window.supabase && window.SUPABASE_URL !== "YOUR_SUPABASE_URL_HERE") {
    supabaseClient = window.supabase.createClient(window.SUPABASE_URL, window.SUPABASE_ANON_KEY);
  }
  return supabaseClient;
}

/**
 * Submit contact message to Supabase
 */
async function submitContactToSupabase(name, email, message) {
  const client = getSupabaseClient();
  
  if (!client) {
    console.warn("Supabase credentials not configured yet. Falling back to local simulation.");
    return { success: true, simulated: true };
  }

  try {
    const { data, error } = await client
      .from('contact_messages')
      .insert([{ name, email, message }]);

    if (error) throw error;
    return { success: true, data };
  } catch (err) {
    console.error("Error sending message to Supabase:", err);
    throw err;
  }
}
