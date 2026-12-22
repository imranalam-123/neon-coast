import{createClient}from'@supabase/supabase-js';
// Publishable keys are intended for browser use. Access is protected by database RLS.
const url=import.meta.env.VITE_SUPABASE_URL||'https://auqtkaxffrvdzljvbvne.supabase.co';
const publishableKey=import.meta.env.VITE_SUPABASE_PUBLISHABLE_KEY||import.meta.env.VITE_SUPABASE_ANON_KEY||'sb_publishable_90z482A3vJmSamyHR6O7sQ_Q7lwUKoA';
export const supabase=createClient(url,publishableKey,{auth:{persistSession:true,autoRefreshToken:true,detectSessionInUrl:true}});
