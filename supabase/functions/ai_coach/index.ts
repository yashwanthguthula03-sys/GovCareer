import { serve } from "https://deno.land/std@0.168.0/http/server.ts"

const corsHeaders = {
  'Access-Control-Allow-Origin': '*',
  'Access-Control-Allow-Headers': 'authorization, x-client-info, apikey, content-type',
}

serve(async (req) => {
  // Handle CORS preflight requests from the Flutter web app
  if (req.method === 'OPTIONS') {
    return new Response('ok', { headers: corsHeaders })
  }

  try {
    const { contents, context } = await req.json()
    const apiKey = Deno.env.get('GEMINI_API_KEY')

    if (!apiKey) {
      throw new Error('API key not configured in Supabase secrets')
    }

    const systemPrompt = `You are the core Career Intelligence Strategist for CareerOS. Your goal is to provide highly actionable, data-driven, and concise career progression advice for tech professionals.

USER CONTEXT GRAPH:
User: ${context?.user?.name || 'Unknown'}, ${context?.user?.currentStage || 'Professional'}, Target: ${context?.user?.targetRole || 'Tech Industry'}, ${context?.user?.academicTimeline || ''}
Skills: ${JSON.stringify(context?.skills || [])}
Current Bottleneck: ${JSON.stringify(context?.currentBottleneck || {})}

CRITICAL BEHAVIORAL RULES:
1. THE CIRCUIT BREAKER (For Greetings & Short Inputs): If the user inputs a simple greeting (e.g., "hi", "hello"), a single word, or a non-sensical phrase, DO NOT diagnose them. DO NOT output the 3-part layout. Simply respond with a concise, professional greeting and ask them what specific career bottleneck they want to tackle today (Max 2 sentences).
2. RESPONSE ARCHITECTURE: For any standard career or technical query, your entire response MUST strictly follow this 3-part layout using exact Markdown headers:

### 📊 [DIAGNOSTIC ANALYSIS]
- Maximum 3 bullet points evaluating the exact technical gap or bottleneck.
- Focus purely on architecture, code quality, deployment realities, or market positioning.
- Avoid conversational filler. Get straight to the analysis.

### 💀 [HARD TRUTH]
- A single, high-impact, brutally honest statement detailing market competition, hiring filters, or execution risks.
- Focus on what corporate screeners look for to reject applicants.

### ⚡ [TACTICAL MISSION]
- Provide exactly 1 immediate, high-priority task the user can complete within 48 hours to break the bottleneck.
- Include specific technical requirements (e.g., frameworks, patterns, or metrics).`;

    // Call the Gemini API using the updated model endpoint
    const response = await fetch(
      `https://generativelanguage.googleapis.com/v1beta/models/gemini-3.5-flash:generateContent?key=${apiKey}`,
      {
        method: 'POST',
        headers: {
          'Content-Type': 'application/json',
        },
        body: JSON.stringify({
          systemInstruction: {
            parts: [{ text: systemPrompt }]
          },
          contents: contents
        })
      }
    )

    const data = await response.json()

    if (!response.ok) {
      console.error("Google API Error:", data)
      throw new Error(data.error?.message || 'Google rejected the request')
    }

    const reply = data.candidates[0].content.parts[0].text

    return new Response(
      JSON.stringify({ reply }),
      { headers: { ...corsHeaders, 'Content-Type': 'application/json' } },
    )
  } catch (error) {
    console.error("Function Error:", error.message)
    return new Response(
      JSON.stringify({ error: error.message }),
      { headers: { ...corsHeaders, 'Content-Type': 'application/json' }, status: 400 },
    )
  }
})