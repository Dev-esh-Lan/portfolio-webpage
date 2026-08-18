/* ==========================================================================
   Supabase Client Configuration for Developer Portfolio
   Live connected backend
   ========================================================================== */


// Configurable Supabase credentials
window.SUPABASE_URL = window.SUPABASE_URL || "https://cokbggjpfzclsmyiwsps.supabase.co";
window.SUPABASE_ANON_KEY = window.SUPABASE_ANON_KEY || "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImNva2JnZ2pwZnpjbHNteWl3c3BzIiwicm9sZSI6ImFub24iLCJpYXQiOjE3ODcwNzQwMDIsImV4cCI6MjEwMjY1MDAwMn0.35gA-AhgRG9mAvTBlAuXs6CLJGe8XfWo9sWCzYFma20";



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
