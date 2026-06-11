import { serve } from "https://deno.land/std@0.168.0/http/server.ts";
import { createClient } from "https://esm.sh/@supabase/supabase-js@2";

// ─── CORS headers (required for Supabase Edge Functions) ─────────────────────
const corsHeaders = {
  "Access-Control-Allow-Origin": "*",
  "Access-Control-Allow-Headers":
    "authorization, x-client-info, apikey, content-type",
};

// ─── Type definitions ─────────────────────────────────────────────────────────
interface RequestPayload {
  job_id: string;
  action: "track" | "untrack";
}

interface SuccessResponse {
  success: true;
  tracked: boolean;
  job_id: string;
}

interface ErrorResponse {
  success: false;
  error: string;
  code: string;
}

// ─── Helper: structured JSON response ────────────────────────────────────────
function jsonResponse(
  body: SuccessResponse | ErrorResponse,
  status: number,
): Response {
  return new Response(JSON.stringify(body), {
    status,
    headers: { ...corsHeaders, "Content-Type": "application/json" },
  });
}

// ─── Main handler ─────────────────────────────────────────────────────────────
serve(async (req: Request) => {
  // Handle CORS preflight
  if (req.method === "OPTIONS") {
    return new Response("ok", { headers: corsHeaders });
  }

  // Only accept POST
  if (req.method !== "POST") {
    return jsonResponse(
      { success: false, error: "Method not allowed.", code: "METHOD_NOT_ALLOWED" },
      405,
    );
  }

  try {
    // ── 1. Authenticate: Extract JWT from Authorization header ─────────────────
    //    SECURITY: We NEVER trust a user_id from the request body.
    //    The user identity is resolved exclusively from the signed JWT.
    const authHeader = req.headers.get("Authorization");
    if (!authHeader || !authHeader.startsWith("Bearer ")) {
      return jsonResponse(
        { success: false, error: "Missing or invalid Authorization header.", code: "AUTH_MISSING" },
        401,
      );
    }
    const jwt = authHeader.replace("Bearer ", "");

    // ── 2. Build an authenticated Supabase client ──────────────────────────────
    //    We use the service_role key for the DB client so our server-side
    //    write can bypass RLS (the user's identity has already been verified
    //    through the JWT — this is the Zero-Trust pattern).
    const supabaseUrl = Deno.env.get("SUPABASE_URL");
    const serviceRoleKey = Deno.env.get("SUPABASE_SERVICE_ROLE_KEY");

    if (!supabaseUrl || !serviceRoleKey) {
      console.error("❌ Missing SUPABASE_URL or SUPABASE_SERVICE_ROLE_KEY env vars");
      return jsonResponse(
        { success: false, error: "Server configuration error.", code: "SERVER_CONFIG_ERROR" },
        500,
      );
    }

    // Create an admin client using the service role key
    const adminClient = createClient(supabaseUrl, serviceRoleKey, {
      auth: { persistSession: false },
    });

    // Create a temporary client just to validate the user JWT
    const userClient = createClient(supabaseUrl, Deno.env.get("SUPABASE_ANON_KEY") ?? "", {
      global: { headers: { Authorization: `Bearer ${jwt}` } },
      auth: { persistSession: false },
    });

    // Validate the JWT and extract the authenticated user's UUID
    const { data: { user }, error: authError } = await userClient.auth.getUser();

    if (authError || !user) {
      console.warn("⚠️ JWT validation failed:", authError?.message);
      return jsonResponse(
        { success: false, error: "Authentication failed. Invalid or expired token.", code: "AUTH_INVALID" },
        401,
      );
    }

    const authenticatedUserId = user.id; // Trusted server-side UUID

    // ── 3. Validate request body ───────────────────────────────────────────────
    let payload: RequestPayload;
    try {
      payload = await req.json() as RequestPayload;
    } catch {
      return jsonResponse(
        { success: false, error: "Invalid JSON body.", code: "INVALID_JSON" },
        400,
      );
    }

    const { job_id, action } = payload;

    if (!job_id || typeof job_id !== "string" || job_id.trim() === "") {
      return jsonResponse(
        { success: false, error: "job_id must be a non-empty string.", code: "INVALID_JOB_ID" },
        400,
      );
    }

    if (action !== "track" && action !== "untrack") {
      return jsonResponse(
        { success: false, error: 'action must be "track" or "untrack".', code: "INVALID_ACTION" },
        400,
      );
    }

    const sanitizedJobId = job_id.trim();

    // ── 4. Business Logic ──────────────────────────────────────────────────────
    if (action === "track") {
      // Upsert: safe to call multiple times (idempotent)
      const { error: dbError } = await adminClient
        .from("v5_tracked_recruitments")
        .upsert(
          {
            user_id: authenticatedUserId,
            job_id: sanitizedJobId,
            tracking_status: "Following",
            notifications_enabled: true,
            updated_at: new Date().toISOString(),
          },
          { onConflict: "user_id,job_id" }, // Upsert key
        );

      if (dbError) {
        console.error("❌ DB upsert failed:", dbError.message);
        return jsonResponse(
          { success: false, error: "Failed to track job. Please try again.", code: "DB_ERROR" },
          500,
        );
      }

      console.log(`✅ Tracked: user=${authenticatedUserId}, job=${sanitizedJobId}`);
      return jsonResponse({ success: true, tracked: true, job_id: sanitizedJobId }, 200);

    } else {
      // action === "untrack" — hard delete (clean, auditable)
      const { error: dbError } = await adminClient
        .from("v5_tracked_recruitments")
        .delete()
        .eq("user_id", authenticatedUserId)
        .eq("job_id", sanitizedJobId);

      if (dbError) {
        console.error("❌ DB delete failed:", dbError.message);
        return jsonResponse(
          { success: false, error: "Failed to untrack job. Please try again.", code: "DB_ERROR" },
          500,
        );
      }

      console.log(`✅ Untracked: user=${authenticatedUserId}, job=${sanitizedJobId}`);
      return jsonResponse({ success: true, tracked: false, job_id: sanitizedJobId }, 200);
    }

  } catch (err) {
    // Catch-all for unexpected errors
    const message = err instanceof Error ? err.message : "Unknown error";
    console.error("🔥 Unhandled exception:", message);
    return jsonResponse(
      { success: false, error: "An unexpected error occurred.", code: "INTERNAL_ERROR" },
      500,
    );
  }
});
