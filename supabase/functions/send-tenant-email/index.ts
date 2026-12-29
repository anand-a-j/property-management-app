// Supabase Edge Function: send-tenant-email
// Deploy with: supabase functions deploy send-tenant-email
// Required secrets:
//   RESEND_API_KEY
//   EMAIL_FROM (e.g. "Naseem Property <noreply@yourdomain.com>")
// Optional secrets:
//   ANDROID_APP_URL
//   IOS_APP_URL

import { serve } from "https://deno.land/std@0.177.0/http/server.ts";
import { createClient } from "https://esm.sh/@supabase/supabase-js@2";

const corsHeaders = {
  "Access-Control-Allow-Origin": "*",
  "Access-Control-Allow-Headers":
    "authorization, x-client-info, apikey, content-type",
};

interface EmailRequestBody {
  type:
    | "invitation"
    | "rejection"
    | "renewal_proposal"
    | "renewal_terms_shared"
    | "move_out_initiated";
  lease_id: string;
  movement_id?: string;
  reason?: string;
  proposed_rent?: number;
  confirmation_deadline?: string;
}

serve(async (req) => {
  if (req.method === "OPTIONS") {
    return new Response("ok", { headers: corsHeaders });
  }

  try {
    const resendApiKey = Deno.env.get("RESEND_API_KEY");
    const emailFrom =
      Deno.env.get("EMAIL_FROM") ?? "Naseem Property <onboarding@resend.dev>";
    const androidAppUrl =
      Deno.env.get("ANDROID_APP_URL") ??
      "https://play.google.com/store/apps";
    const iosAppUrl =
      Deno.env.get("IOS_APP_URL") ??
      "https://apps.apple.com";

    if (!resendApiKey) {
      return new Response(
        JSON.stringify({
          success: false,
          error: "RESEND_API_KEY secret is not configured.",
        }),
        {
          status: 500,
          headers: { ...corsHeaders, "Content-Type": "application/json" },
        },
      );
    }

    const body = (await req.json()) as EmailRequestBody;
    if (!body?.type || !body?.lease_id) {
      return new Response(
        JSON.stringify({
          success: false,
          error: "Missing required fields: type and lease_id.",
        }),
        {
          status: 400,
          headers: { ...corsHeaders, "Content-Type": "application/json" },
        },
      );
    }

    const supabaseUrl = Deno.env.get("SUPABASE_URL")!;
    const serviceRoleKey = Deno.env.get("SUPABASE_SERVICE_ROLE_KEY")!;
    const supabase = createClient(supabaseUrl, serviceRoleKey);

    const { data: lease, error: leaseError } = await supabase
      .from("leases")
      .select(
        `
        id,
        lease_number,
        start_date,
        end_date,
        annual_rent,
        security_deposit,
        payment_frequency,
        number_of_cheques,
        lease_url,
        resident:profiles!leases_resident_id_fkey(id, name, email),
        unit:units!leases_unit_id_fkey(
          id,
          name,
          community:communities!units_community_id_fkey(id, name)
        )
      `,
      )
      .eq("id", body.lease_id)
      .single();

    if (leaseError || !lease) {
      return new Response(
        JSON.stringify({
          success: false,
          error: leaseError?.message ?? "Lease not found.",
        }),
        {
          status: 404,
          headers: { ...corsHeaders, "Content-Type": "application/json" },
        },
      );
    }

    const resident = lease.resident as {
      id: string;
      name: string;
      email: string;
    };
    const unit = lease.unit as {
      id: string;
      name: string;
      community: { id: string; name: string };
    };

    if (!resident?.email) {
      return new Response(
        JSON.stringify({
          success: false,
          error: "Resident email not found.",
        }),
        {
          status: 400,
          headers: { ...corsHeaders, "Content-Type": "application/json" },
        },
      );
    }

    let leaseDocLinkHtml = "";
    if (lease.lease_url) {
      const { data: signed } = await supabase.storage
        .from("documents")
        .createSignedUrl(lease.lease_url, 60 * 60 * 24 * 7);

      if (signed?.signedUrl) {
        leaseDocLinkHtml = `<p><a href="${signed.signedUrl}">Download Lease Document</a> (link valid for 7 days)</p>`;
      }
    }

    let subject = "";
    let html = "";

    if (body.type === "invitation") {
      subject = `Welcome to ${unit?.community?.name ?? "your new home"} – Complete Your Onboarding`;
      html = `
        <div style="font-family: Arial, sans-serif; line-height: 1.6; color: #222;">
          <h2>Welcome, ${resident.name || "Resident"}!</h2>
          <p>Your lease has been assigned and is ready for onboarding. Please sign in to the app using this email address (<strong>${resident.email}</strong>) to complete your tenant onboarding.</p>
          <h3>Lease Summary</h3>
          <ul>
            <li><strong>Lease Number:</strong> ${lease.lease_number}</li>
            <li><strong>Community:</strong> ${unit?.community?.name ?? "-"}</li>
            <li><strong>Unit:</strong> ${unit?.name ?? "-"}</li>
            <li><strong>Period:</strong> ${lease.start_date} to ${lease.end_date}</li>
            <li><strong>Annual Rent:</strong> AED ${lease.annual_rent}</li>
            <li><strong>Security Deposit:</strong> AED ${lease.security_deposit}</li>
            <li><strong>Payment Frequency:</strong> ${lease.payment_frequency} (${lease.number_of_cheques} cheque(s))</li>
          </ul>
          ${leaseDocLinkHtml}
          <h3>Download the App</h3>
          <p>
            <a href="${androidAppUrl}">Download for Android</a> &nbsp;|&nbsp;
            <a href="${iosAppUrl}">Download for iOS</a>
          </p>
        </div>
      `;
    } else if (body.type === "rejection") {
      const reason = body.reason?.trim() || "Please review and update your submitted details.";
      subject = `Action Required: Update Your Move-In Onboarding (${lease.lease_number})`;
      html = `
        <div style="font-family: Arial, sans-serif; line-height: 1.6; color: #222;">
          <h2>Hi ${resident.name || "Resident"},</h2>
          <p>Your property manager reviewed your move-in onboarding submission for <strong>${unit?.community?.name ?? ""} – ${unit?.name ?? ""}</strong> (${lease.lease_number}) and requested the following changes:</p>
          <blockquote style="border-left: 4px solid #d9534f; padding-left: 12px; color: #a94442;">
            ${reason}
          </blockquote>
          <p>Please open the app, update the required details or documents, and resubmit your onboarding request for approval.</p>
        </div>
      `;
    } else if (body.type === "renewal_proposal") {
      subject = `Lease Renewal Proposal – ${unit?.community?.name ?? ""} ${unit?.name ?? ""} (${lease.lease_number})`;
      html = `
        <div style="font-family: Arial, sans-serif; line-height: 1.6; color: #222;">
          <h2>Hi ${resident.name || "Resident"},</h2>
          <p>Your lease for <strong>${unit?.community?.name ?? ""} – ${unit?.name ?? ""}</strong> expires on <strong>${lease.end_date}</strong>.</p>
          <h3>Renewal Proposal</h3>
          <ul>
            <li><strong>Current Annual Rent:</strong> AED ${lease.annual_rent}</li>
            <li><strong>Proposed New Annual Rent:</strong> AED ${body.proposed_rent ?? lease.annual_rent}</li>
            <li><strong>Lease Expiry Date:</strong> ${lease.end_date}</li>
            <li><strong>Confirmation Deadline:</strong> ${body.confirmation_deadline ?? "60 days before expiry"}</li>
          </ul>
          <p>Please open the app to confirm whether you would like to <strong>Renew Lease</strong> or <strong>Move Out</strong> before the confirmation deadline.</p>
        </div>
      `;
    } else if (body.type === "renewal_terms_shared") {
      subject = `New Lease Renewal Terms Ready for Acceptance (${lease.lease_number})`;
      html = `
        <div style="font-family: Arial, sans-serif; line-height: 1.6; color: #222;">
          <h2>Hi ${resident.name || "Resident"},</h2>
          <p>Your property manager has prepared the new renewal lease agreement for <strong>${unit?.community?.name ?? ""} – ${unit?.name ?? ""}</strong>.</p>
          <p>Please open the app to review the agreement, accept the payment schedule and terms, and submit your renewal cheque details.</p>
          ${leaseDocLinkHtml}
        </div>
      `;
    } else if (body.type === "move_out_initiated") {
      subject = `Move-Out Process Initiated – ${unit?.name ?? ""} (${lease.lease_number})`;
      html = `
        <div style="font-family: Arial, sans-serif; line-height: 1.6; color: #222;">
          <h2>Hi ${resident.name || "Resident"},</h2>
          <p>Your move-out request for <strong>${unit?.community?.name ?? ""} – ${unit?.name ?? ""}</strong> (${lease.lease_number}) has been recorded.</p>
          <p>Your property manager will schedule a pre-move-out property inspection and coordinate your security deposit settlement before your lease expiry on <strong>${lease.end_date}</strong>.</p>
        </div>
      `;
    } else {
      return new Response(
        JSON.stringify({ success: false, error: "Unsupported email type." }),
        {
          status: 400,
          headers: { ...corsHeaders, "Content-Type": "application/json" },
        },
      );
    }

    const resendRes = await fetch("https://api.resend.com/emails", {
      method: "POST",
      headers: {
        Authorization: `Bearer ${resendApiKey}`,
        "Content-Type": "application/json",
      },
      body: JSON.stringify({
        from: emailFrom,
        to: [resident.email],
        subject,
        html,
      }),
    });

    const resendJson = await resendRes.json();

    if (!resendRes.ok) {
      return new Response(
        JSON.stringify({
          success: false,
          error: resendJson?.message ?? "Failed to send email via Resend.",
        }),
        {
          status: resendRes.status,
          headers: { ...corsHeaders, "Content-Type": "application/json" },
        },
      );
    }

    return new Response(
      JSON.stringify({ success: true, id: resendJson?.id }),
      {
        status: 200,
        headers: { ...corsHeaders, "Content-Type": "application/json" },
      },
    );
  } catch (err) {
    return new Response(
      JSON.stringify({
        success: false,
        error: err instanceof Error ? err.message : String(err),
      }),
      {
        status: 500,
        headers: { ...corsHeaders, "Content-Type": "application/json" },
      },
    );
  }
});
