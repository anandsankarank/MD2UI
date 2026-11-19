package com.amdui.sample

import android.content.Context
import androidx.compose.foundation.background
import androidx.compose.foundation.horizontalScroll
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.Spacer
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.width
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.foundation.verticalScroll
import androidx.compose.material3.AlertDialog
import androidx.compose.material3.Button
import androidx.compose.material3.Card
import androidx.compose.material3.CardDefaults
import androidx.compose.material3.FilterChip
import androidx.compose.material3.FilterChipDefaults
import androidx.compose.material3.OutlinedButton
import androidx.compose.material3.OutlinedTextField
import androidx.compose.material3.Text
import androidx.compose.material3.TextButton
import androidx.compose.runtime.Composable
import androidx.compose.runtime.LaunchedEffect
import androidx.compose.runtime.MutableState
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateListOf
import androidx.compose.runtime.mutableStateMapOf
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.rememberCoroutineScope
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.clip
import androidx.compose.ui.draw.alpha
import androidx.compose.foundation.interaction.MutableInteractionSource
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.platform.LocalClipboardManager
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.focus.FocusRequester
import androidx.compose.ui.focus.focusRequester
import androidx.compose.ui.text.AnnotatedString
import androidx.compose.foundation.clickable
import androidx.compose.foundation.layout.PaddingValues
import androidx.compose.foundation.text.BasicTextField
import androidx.compose.material3.HorizontalDivider
import androidx.compose.ui.text.TextStyle
import androidx.compose.ui.text.font.FontFamily
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import com.amdui.MarkdownView
import com.amdui.entity.MarkdownAction
import com.amdui.entity.MarkdownVariable
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.delay
import kotlinx.coroutines.launch
import kotlinx.coroutines.withContext
import org.json.JSONArray
import org.json.JSONObject
import java.io.OutputStreamWriter
import java.net.HttpURLConnection
import java.net.URL

enum class AndroidLlmProvider(
    val label: String,
    val defaultModel: String,
    val requiresKey: Boolean,
    val keyPlaceholder: String
) {
    Simulated("⚡ Simulated (No Key)", "amdui-sim-v1", false, "No API Key Required"),
    Gemini("✨ Google Gemini", "gemini-3.8-flash", true, "Gemini API Key (AIzaSy...)"),
    Claude("🎭 Anthropic Claude", "claude-sonnet-4-20250514", true, "Claude API Key (sk-ant-...)"),
    OpenAI("🧠 ChatGPT (OpenAI)", "gpt-4o-mini", true, "ChatGPT API Key (sk-...)"),
    Ollama("🦙 Local Ollama", "llama3.2", false, "No API Key Required")
}

enum class TurnDisplayMode(val label: String) {
    Preview("UI"),
    Edit("Edit"),
    Split("Split")
}

data class ChatTurn(
    val id: Int,
    val isUser: Boolean,
    val content: String,
    val isActionTurn: Boolean = false,
    val displayMode: TurnDisplayMode = TurnDisplayMode.Preview,
    val telemetry: String = ""
)

private const val COMPACT_SYSTEM_PROMPT = """You are an AI UI agent that responds exclusively in raw A-MarkdownUI (.mdui) markup (never wrap your entire response in ```mdui code fences).
In addition to standard Markdown (# headings, **bold**, lists, | tables |), use these 6 A-MarkdownUI directives to build interactive native UIs:

1. STATE (@key): Declare reactive variables at the top of the document:
   @cabin("economy")  @passengers(2)  @items([{"id":"1","name":"Pro Plan","price":49}])
2. INTERPOLATION ({{ }}): Inline variables, math, fallbacks, filters, and styles:
   {{ passengers * 199 | 0 | currency }{.bold, #38bdf8}} (Filters: currency, percent, date, relativeTime, countdown, uppercase)
3. CONTAINERS (:::): Wrap sections in ::: card, ::: grid (auto-responsive for side-by-side cards), ::: row, ::: flow (for buttons & tags), ::: auto, ::: hero, or ::: barChart / ::: lineChart / ::: pieChart (with a pipe table inside). Close every container with :::. Stack mutually exclusive conditional views directly (never wrap conditional tabs inside ::: grid). Add conditionals via ::: card if: @cabin == "business".
4. INPUTS (???): Interactive form controls bound to @id:
   ??? cabin
   typeOf: segmented
   options: ["economy", "business", "first"]
   label: Select Cabin Class
   ???
   (Supported typeOf: text, email, password, number, phone, picker, segmented, toggle, slider, date)
   Add validation: /// email: empty -> "Email is required" or /// confirm: != @password -> "Must match"
5. CONDITIONALS (|||) & LOOPS (~~~):
   - Prefer conditional containers: ::: card if: @cabin == "business" ... :::
   - Or conditional blocks (always close EVERY ||| block with its own |||; use else: inside):
     ||| @cabin == "business"
     Lie-flat suite
     else:
     Standard seat
     |||
   - Loops: ~~~ items as item ... {{ item.name }} ... ~~~
6. ACTIONS:
   - Local state mutation: [+ Passenger](action:set:passengers={{passengers+1}}){secondary}
   - Submit / Agent turn trigger: [Confirm Booking](action:submit){primary}

When the user clicks a submit/named action button, you will receive:
[USER_UI_ACTION] {"action":"...","state":{...}}
Respond with the next interactive .mdui screen reflecting their submitted state."""

@Composable
fun AIChatScreen(onToast: (String) -> Unit) {
    val scope = rememberCoroutineScope()
    val scrollState = rememberScrollState()
    val clipboardManager = LocalClipboardManager.current

    val turns = remember { mutableStateListOf<ChatTurn>() }
    val turnStates = remember { mutableStateMapOf<Int, MutableState<Map<String, MarkdownVariable>>>() }
    val submittedTurnIds = remember { mutableStateListOf<Int>() }
    var nextId by remember { mutableStateOf(1) }

    var inputText by remember { mutableStateOf("") }
    var isStreaming by remember { mutableStateOf(false) }

    val context = LocalContext.current
    val prefs = remember { context.getSharedPreferences("amdui_llm_prefs", Context.MODE_PRIVATE) }

    var provider by remember { mutableStateOf(AndroidLlmProvider.Simulated) }
    var modelName by remember { mutableStateOf(AndroidLlmProvider.Simulated.defaultModel) }
    var geminiKey by remember { mutableStateOf(prefs.getString("amdui_key_gemini", "") ?: "") }
    var claudeKey by remember { mutableStateOf(prefs.getString("amdui_key_claude", "") ?: "") }
    var openaiKey by remember { mutableStateOf(prefs.getString("amdui_key_openai", "") ?: "") }
    var systemPrompt by remember { mutableStateOf(COMPACT_SYSTEM_PROMPT) }
    var showConfigDialog by remember { mutableStateOf(false) }

    fun activeApiKey(): String = when (provider) {
        AndroidLlmProvider.Gemini -> geminiKey.trim()
        AndroidLlmProvider.Claude -> claudeKey.trim()
        AndroidLlmProvider.OpenAI -> openaiKey.trim()
        else -> ""
    }

    fun updateActiveApiKey(newValue: String) {
        when (provider) {
            AndroidLlmProvider.Gemini -> {
                geminiKey = newValue
                prefs.edit().putString("amdui_key_gemini", newValue.trim()).apply()
            }
            AndroidLlmProvider.Claude -> {
                claudeKey = newValue
                prefs.edit().putString("amdui_key_claude", newValue.trim()).apply()
            }
            AndroidLlmProvider.OpenAI -> {
                openaiKey = newValue
                prefs.edit().putString("amdui_key_openai", newValue.trim()).apply()
            }
            else -> {}
        }
    }

    val focusRequester = remember { FocusRequester() }

    val starterPrompts = remember(context) {
        AndroidMocksRepository.getStarters(context).map { it.label to it.prompt }
    }

    fun sendTurn(
        userText: String,
        actionName: String? = null,
        actionState: Map<String, String>? = null,
        actionLabel: String? = null
    ) {
        if (isStreaming) return
        scope.launch {
            isStreaming = true
            val userTurnId = nextId++
            val promptContent: String
            if (actionName != null && actionState != null) {
                val mutableState = actionState.toMutableMap()
                val displayMsg = AndroidMocksRepository.getActionDisplayMessage(context, actionName, mutableState, actionLabel)
                val json = JSONObject()
                json.put("action", actionName)
                val stateObj = JSONObject()
                mutableState.forEach { (k, v) -> stateObj.put(k, v) }
                json.put("state", stateObj)
                promptContent = "User Action: $displayMsg\n[USER_UI_ACTION] $json"
                turns.add(ChatTurn(id = userTurnId, isUser = true, content = displayMsg, isActionTurn = true))
            } else {
                promptContent = userText
                turns.add(ChatTurn(id = userTurnId, isUser = true, content = userText, isActionTurn = false))
            }

            val assistantTurnId = nextId++
            turnStates[assistantTurnId] = mutableStateOf(emptyMap())
            turns.add(ChatTurn(id = assistantTurnId, isUser = false, content = "", telemetry = "Streaming..."))
            val assistantIdx = turns.lastIndex

            if (provider == AndroidLlmProvider.Simulated) {
                val delaySeconds = (10..100).random() / 10f
                turns[assistantIdx] = turns[assistantIdx].copy(telemetry = "Thinking (${delaySeconds}s)...")
                delay((delaySeconds * 1000).toLong())

                val fullMdui = AndroidMocksRepository.resolveResponse(context, userText, actionName, actionState)
                val lines = fullMdui.split("\n")
                val builder = StringBuilder()
                for ((i, line) in lines.withIndex()) {
                    if (i > 0) builder.append("\n")
                    builder.append(line)
                    val cur = builder.toString()
                    val tok = (cur.length / 4).coerceAtLeast(1)
                    turns[assistantIdx] = turns[assistantIdx].copy(
                        content = cur,
                        telemetry = "$tok tok · ${cur.toByteArray().size} B"
                    )
                    delay(20)
                }
                val finalStr = builder.toString()
                val tok = (finalStr.length / 4).coerceAtLeast(1)
                turns[assistantIdx] = turns[assistantIdx].copy(
                    content = finalStr,
                    telemetry = "✓ $tok tok · ${finalStr.toByteArray().size} B"
                )
            } else {
                try {
                    val key = activeApiKey()
                    if (provider.requiresKey && key.isEmpty()) {
                        throw IllegalArgumentException("Missing API Key for ${provider.label}. Tap '🔑 API Keys' at the top to enter your Gemini, Claude, or ChatGPT API key.")
                    }
                    val reply = withContext(Dispatchers.IO) {
                        requestCloudLlm(context, provider, modelName, key, systemPrompt, promptContent)
                    }
                    val tok = (reply.length / 4).coerceAtLeast(1)
                    turns[assistantIdx] = turns[assistantIdx].copy(
                        content = reply,
                        telemetry = "✓ $tok tok · ${reply.toByteArray().size} B"
                    )
                } catch (e: Exception) {
                    val errMdui = "::: negativeCard\n### ⚠️ LLM Request Failed\n${e.message ?: "Error"}\n:::"
                    turns[assistantIdx] = turns[assistantIdx].copy(
                        content = errMdui,
                        telemetry = "Error"
                    )
                }
            }
            isStreaming = false
        }
    }

    LaunchedEffect(Unit) {
        if (turns.isEmpty()) {
            sendTurn(starterPrompts[0].second)
        }
    }

    Column(modifier = Modifier.fillMaxSize()) {
        // Provider & Starter Chips Bar
        Row(
            modifier = Modifier
                .fillMaxWidth()
                .background(Color.White)
                .horizontalScroll(rememberScrollState())
                .padding(horizontal = 12.dp, vertical = 6.dp),
            verticalAlignment = Alignment.CenterVertically,
            horizontalArrangement = Arrangement.spacedBy(6.dp)
        ) {
            FilterChip(
                selected = true,
                onClick = { showConfigDialog = true },
                label = { Text(provider.label, fontSize = 11.sp, fontWeight = FontWeight.Bold) },
                colors = FilterChipDefaults.filterChipColors(
                    selectedContainerColor = Color(0xFFEEF2FF),
                    selectedLabelColor = Color(0xFF4338CA)
                )
            )
            FilterChip(
                selected = false,
                onClick = { showConfigDialog = true },
                label = { Text("🔑 API Keys", fontSize = 11.sp, fontWeight = FontWeight.SemiBold) }
            )
            starterPrompts.forEach { (label, prompt) ->
                FilterChip(
                    selected = false,
                    onClick = {
                        submittedTurnIds.clear()
                        sendTurn(prompt)
                    },
                    label = { Text(label, fontSize = 11.sp) }
                )
            }
        }

        if (provider.requiresKey) {
            Row(
                modifier = Modifier
                    .fillMaxWidth()
                    .background(Color(0xFFF8FAFC))
                    .padding(horizontal = 12.dp, vertical = 4.dp),
                verticalAlignment = Alignment.CenterVertically,
                horizontalArrangement = Arrangement.spacedBy(8.dp)
            ) {
                OutlinedTextField(
                    value = activeApiKey(),
                    onValueChange = { updateActiveApiKey(it) },
                    label = { Text(provider.keyPlaceholder, fontSize = 11.sp) },
                    singleLine = true,
                    modifier = Modifier.weight(1f)
                )
                Text(
                    text = if (activeApiKey().isEmpty()) "Missing" else "✓ Saved",
                    fontSize = 11.sp,
                    fontWeight = FontWeight.Bold,
                    color = if (activeApiKey().isEmpty()) Color(0xFFD97706) else Color(0xFF059669)
                )
            }
        }

        // Chat Stream
        Column(
            modifier = Modifier
                .weight(1f)
                .fillMaxWidth()
                .verticalScroll(scrollState)
                .padding(12.dp),
            verticalArrangement = Arrangement.spacedBy(12.dp)
        ) {
            turns.forEachIndexed { idx, turn ->
                if (turn.isUser) {
                    Row(
                        modifier = Modifier.fillMaxWidth(),
                        horizontalArrangement = Arrangement.End
                    ) {
                        Column(horizontalAlignment = Alignment.End) {
                            Text(
                                text = if (turn.isActionTurn) "⚡ Bidirectional UI Action → LLM" else "You",
                                fontSize = 10.sp,
                                color = Color(0xFF6B7280)
                            )
                            Box(
                                modifier = Modifier
                                    .clip(RoundedCornerShape(12.dp))
                                    .background(if (turn.isActionTurn) Color(0xFF1E293B) else Color(0xFF2563EB))
                                    .clickable {
                                        clipboardManager.setText(AnnotatedString(turn.content))
                                    }
                                    .padding(horizontal = 12.dp, vertical = 8.dp)
                            ) {
                                Text(
                                    text = turn.content,
                                    color = Color.White,
                                    fontSize = if (turn.isActionTurn) 11.sp else 13.sp,
                                    fontFamily = if (turn.isActionTurn) FontFamily.Monospace else FontFamily.Default
                                )
                            }
                        }
                    }
                } else {
                    Card(
                        modifier = Modifier.fillMaxWidth(),
                        colors = CardDefaults.cardColors(containerColor = Color.White),
                        elevation = CardDefaults.cardElevation(defaultElevation = 2.dp)
                    ) {
                        Column(modifier = Modifier.padding(12.dp)) {
                            Row(
                                modifier = Modifier.fillMaxWidth(),
                                verticalAlignment = Alignment.CenterVertically
                            ) {
                                Text(
                                    text = "🤖 A-MDUI Agent ($modelName)",
                                    fontSize = 11.sp,
                                    fontWeight = FontWeight.SemiBold,
                                    color = Color(0xFF4B5563)
                                )
                                Spacer(modifier = Modifier.width(6.dp))
                                if (turn.telemetry.isNotEmpty()) {
                                    Text(
                                        text = turn.telemetry,
                                        fontSize = 10.sp,
                                        fontFamily = FontFamily.Monospace,
                                        color = Color(0xFF059669)
                                    )
                                }
                                Spacer(modifier = Modifier.weight(1f))
                                TextButton(
                                    onClick = {
                                        clipboardManager.setText(AnnotatedString(turn.content))
                                        onToast("✓ Copied .mdui markup")
                                    },
                                    contentPadding = PaddingValues(horizontal = 6.dp, vertical = 2.dp)
                                ) {
                                    Text("📋 Copy", fontSize = 11.sp)
                                }

                                // Mode selector: [UI | Edit | Split]
                                Row(
                                    modifier = Modifier
                                        .clip(RoundedCornerShape(6.dp))
                                        .background(Color(0xFFF3F4F6))
                                        .padding(2.dp),
                                    verticalAlignment = Alignment.CenterVertically
                                ) {
                                    TurnDisplayMode.values().forEach { mode ->
                                        val isSelected = turn.displayMode == mode
                                        Box(
                                            modifier = Modifier
                                                .clip(RoundedCornerShape(4.dp))
                                                .background(if (isSelected) Color.White else Color.Transparent)
                                                .clickable {
                                                    turns[idx] = turn.copy(displayMode = mode)
                                                }
                                                .padding(horizontal = 7.dp, vertical = 3.dp)
                                        ) {
                                            Text(
                                                text = mode.label,
                                                fontSize = 10.sp,
                                                fontWeight = if (isSelected) FontWeight.Bold else FontWeight.Normal,
                                                color = if (isSelected) Color(0xFF2563EB) else Color(0xFF4B5563)
                                            )
                                        }
                                    }
                                }
                            }

                            when (turn.displayMode) {
                                TurnDisplayMode.Preview -> {
                                    val stateHolder = turnStates.getOrPut(turn.id) { mutableStateOf(emptyMap()) }
                                    val isSubmitted = submittedTurnIds.contains(turn.id)
                                    Column(modifier = Modifier.fillMaxWidth()) {
                                        Box(
                                            modifier = Modifier
                                                .fillMaxWidth()
                                                .alpha(if (isSubmitted) 0.72f else 1.0f)
                                        ) {
                                            MarkdownView(
                                                markdown = turn.content,
                                                state = stateHolder,
                                                onAction = { action ->
                                                    if (isSubmitted) {
                                                        onToast("Action already completed")
                                                        return@MarkdownView
                                                    }
                                                    submittedTurnIds.add(turn.id)
                                                    val trigger = action.trigger
                                                    val currentMap = stateHolder.value.mapValues { entry -> entry.value.asString() }
                                                    when (trigger) {
                                                        is MarkdownAction.Trigger.Submit -> {
                                                            onToast("Submitted form to LLM Agent")
                                                            sendTurn("", "submit", currentMap)
                                                        }
                                                        is MarkdownAction.Trigger.Action -> {
                                                            onToast("Dispatched [${trigger.payload}] to LLM Agent")
                                                            sendTurn("", trigger.payload, currentMap)
                                                        }
                                                        else -> {}
                                                    }
                                                }
                                            )
                                            if (isSubmitted) {
                                                Box(
                                                    modifier = Modifier
                                                        .matchParentSize()
                                                        .clickable(
                                                            interactionSource = remember { MutableInteractionSource() },
                                                            indication = null,
                                                            onClick = { onToast("Action already completed") }
                                                        )
                                                )
                                            }
                                        }
                                        if (isSubmitted) {
                                            Row(
                                                modifier = Modifier.padding(top = 4.dp, start = 4.dp),
                                                verticalAlignment = Alignment.CenterVertically,
                                                horizontalArrangement = Arrangement.spacedBy(4.dp)
                                            ) {
                                                Text(
                                                    text = "✓ Action Submitted",
                                                    fontSize = 11.sp,
                                                    fontWeight = FontWeight.Medium,
                                                    color = Color(0xFF10B981)
                                                )
                                            }
                                        }
                                    }
                                }
                                TurnDisplayMode.Edit -> {
                                    Column(
                                        modifier = Modifier
                                            .fillMaxWidth()
                                            .clip(RoundedCornerShape(8.dp))
                                            .background(Color(0xFF0F172A))
                                            .padding(10.dp)
                                    ) {
                                        Row(
                                            modifier = Modifier.fillMaxWidth(),
                                            verticalAlignment = Alignment.CenterVertically
                                        ) {
                                            Text(
                                                text = "✎ Live .mdui Editor",
                                                fontFamily = FontFamily.Monospace,
                                                fontSize = 11.sp,
                                                fontWeight = FontWeight.Bold,
                                                color = Color(0xFF38BDF8)
                                            )
                                            Spacer(modifier = Modifier.weight(1f))
                                            val lines = turn.content.lines().size
                                            val bytes = turn.content.toByteArray(Charsets.UTF_8).size
                                            Text(
                                                text = "$lines lines · $bytes B",
                                                fontFamily = FontFamily.Monospace,
                                                fontSize = 10.sp,
                                                color = Color(0xFF94A3B8)
                                            )
                                        }
                                        Spacer(modifier = Modifier.height(6.dp))
                                        BasicTextField(
                                            value = turn.content,
                                            onValueChange = { newContent ->
                                                turns[idx] = turn.copy(content = newContent)
                                            },
                                            textStyle = TextStyle(
                                                fontFamily = FontFamily.Monospace,
                                                fontSize = 11.sp,
                                                color = Color(0xFFA5B4FC),
                                                lineHeight = 16.sp
                                            ),
                                            modifier = Modifier.fillMaxWidth()
                                        )
                                    }
                                }
                                TurnDisplayMode.Split -> {
                                    Column(
                                        modifier = Modifier.fillMaxWidth(),
                                        verticalArrangement = Arrangement.spacedBy(8.dp)
                                    ) {
                                        Column(
                                            modifier = Modifier
                                                .fillMaxWidth()
                                                .clip(RoundedCornerShape(8.dp))
                                                .background(Color(0xFF0F172A))
                                                .padding(10.dp)
                                        ) {
                                            Row(
                                                modifier = Modifier.fillMaxWidth(),
                                                verticalAlignment = Alignment.CenterVertically
                                            ) {
                                                Text(
                                                    text = "✎ Live .mdui Editor (Top)",
                                                    fontFamily = FontFamily.Monospace,
                                                    fontSize = 11.sp,
                                                    fontWeight = FontWeight.Bold,
                                                    color = Color(0xFF38BDF8)
                                                )
                                                Spacer(modifier = Modifier.weight(1f))
                                                val lines = turn.content.lines().size
                                                val bytes = turn.content.toByteArray(Charsets.UTF_8).size
                                                Text(
                                                    text = "$lines lines · $bytes B",
                                                    fontFamily = FontFamily.Monospace,
                                                    fontSize = 10.sp,
                                                    color = Color(0xFF94A3B8)
                                                )
                                            }
                                            Spacer(modifier = Modifier.height(6.dp))
                                            BasicTextField(
                                                value = turn.content,
                                                onValueChange = { newContent ->
                                                    turns[idx] = turn.copy(content = newContent)
                                                },
                                                textStyle = TextStyle(
                                                    fontFamily = FontFamily.Monospace,
                                                    fontSize = 11.sp,
                                                    color = Color(0xFFA5B4FC),
                                                    lineHeight = 16.sp
                                                ),
                                                modifier = Modifier.fillMaxWidth()
                                            )
                                        }

                                        HorizontalDivider(color = Color(0xFFE5E7EB), thickness = 1.dp)

                                        Row(
                                            modifier = Modifier.fillMaxWidth(),
                                            verticalAlignment = Alignment.CenterVertically
                                        ) {
                                            Text(
                                                text = "✨ Live Rendered UI (Auto-Recomputing)",
                                                fontSize = 10.sp,
                                                fontWeight = FontWeight.SemiBold,
                                                color = Color(0xFF6B7280)
                                            )
                                        }

                                        val stateHolder = turnStates.getOrPut(turn.id) { mutableStateOf(emptyMap()) }
                                        val isSubmitted = submittedTurnIds.contains(turn.id)
                                        Box(
                                            modifier = Modifier
                                                .fillMaxWidth()
                                                .alpha(if (isSubmitted) 0.72f else 1.0f)
                                        ) {
                                            MarkdownView(
                                                markdown = turn.content,
                                                state = stateHolder,
                                                onAction = { action ->
                                                    if (isSubmitted) {
                                                        onToast("Action already completed")
                                                        return@MarkdownView
                                                    }
                                                    submittedTurnIds.add(turn.id)
                                                    val trigger = action.trigger
                                                    val currentMap = stateHolder.value.mapValues { entry -> entry.value.asString() }
                                                    when (trigger) {
                                                        is MarkdownAction.Trigger.Submit -> {
                                                            onToast("Submitted form to LLM Agent")
                                                            sendTurn("", "submit", currentMap)
                                                        }
                                                        is MarkdownAction.Trigger.Action -> {
                                                            onToast("Dispatched [${trigger.payload}] to LLM Agent")
                                                            sendTurn("", trigger.payload, currentMap)
                                                        }
                                                        else -> {}
                                                    }
                                                }
                                            )
                                            if (isSubmitted) {
                                                Box(
                                                    modifier = Modifier
                                                        .matchParentSize()
                                                        .clickable(
                                                            interactionSource = remember { MutableInteractionSource() },
                                                            indication = null,
                                                            onClick = { onToast("Action already completed") }
                                                        )
                                                )
                                            }
                                        }
                                        if (isSubmitted) {
                                            Row(
                                                modifier = Modifier.padding(top = 4.dp, start = 4.dp),
                                                verticalAlignment = Alignment.CenterVertically,
                                                horizontalArrangement = Arrangement.spacedBy(4.dp)
                                            ) {
                                                Text(
                                                    text = "✓ Action Submitted",
                                                    fontSize = 11.sp,
                                                    fontWeight = FontWeight.Medium,
                                                    color = Color(0xFF10B981)
                                                )
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }

        // Composer Bar
        Row(
            modifier = Modifier
                .fillMaxWidth()
                .background(Color.White)
                .padding(horizontal = 12.dp, vertical = 8.dp),
            verticalAlignment = Alignment.CenterVertically
        ) {
            OutlinedTextField(
                value = inputText,
                onValueChange = { inputText = it },
                placeholder = { Text("Ask agent to generate any .mdui screen...", fontSize = 12.sp) },
                modifier = Modifier
                    .weight(1f)
                    .focusRequester(focusRequester),
                singleLine = true
            )
            Spacer(modifier = Modifier.width(8.dp))
            Button(
                onClick = {
                    val t = inputText.trim()
                    if (t.isNotEmpty()) {
                        inputText = ""
                        focusRequester.requestFocus()
                        sendTurn(t)
                        focusRequester.requestFocus()
                    }
                },
                enabled = !isStreaming && inputText.isNotBlank()
            ) {
                Text(if (isStreaming) "..." else "Send")
            }
        }
    }

    if (showConfigDialog) {
        AlertDialog(
            onDismissRequest = { showConfigDialog = false },
            title = { Text("🔑 API Keys & Agent Config", fontWeight = FontWeight.Bold, fontSize = 16.sp) },
            text = {
                Column(
                    modifier = Modifier.verticalScroll(rememberScrollState()),
                    verticalArrangement = Arrangement.spacedBy(8.dp)
                ) {
                    Text("Active Provider:", fontSize = 12.sp, fontWeight = FontWeight.SemiBold)
                    AndroidLlmProvider.values().forEach { p ->
                        OutlinedButton(
                            onClick = {
                                provider = p
                                modelName = p.defaultModel
                            },
                            modifier = Modifier.fillMaxWidth()
                        ) {
                            Text(if (provider == p) "✓ ${p.label}" else p.label, fontSize = 12.sp)
                        }
                    }
                    OutlinedTextField(
                        value = modelName,
                        onValueChange = { modelName = it },
                        label = { Text("Model ID") },
                        singleLine = true,
                        modifier = Modifier.fillMaxWidth()
                    )
                    Spacer(modifier = Modifier.height(4.dp))
                    Text("🔑 API Keys (Saved Locally):", fontSize = 12.sp, fontWeight = FontWeight.SemiBold)
                    OutlinedTextField(
                        value = geminiKey,
                        onValueChange = {
                            geminiKey = it
                            prefs.edit().putString("amdui_key_gemini", it.trim()).apply()
                        },
                        label = { Text("✨ Google Gemini API Key (AIzaSy...)", fontSize = 11.sp) },
                        singleLine = true,
                        modifier = Modifier.fillMaxWidth()
                    )
                    OutlinedTextField(
                        value = claudeKey,
                        onValueChange = {
                            claudeKey = it
                            prefs.edit().putString("amdui_key_claude", it.trim()).apply()
                        },
                        label = { Text("🎭 Anthropic Claude API Key (sk-ant-...)", fontSize = 11.sp) },
                        singleLine = true,
                        modifier = Modifier.fillMaxWidth()
                    )
                    OutlinedTextField(
                        value = openaiKey,
                        onValueChange = {
                            openaiKey = it
                            prefs.edit().putString("amdui_key_openai", it.trim()).apply()
                        },
                        label = { Text("🧠 ChatGPT / OpenAI API Key (sk-...)", fontSize = 11.sp) },
                        singleLine = true,
                        modifier = Modifier.fillMaxWidth()
                    )
                    Spacer(modifier = Modifier.height(4.dp))
                    Text("~220-Token System Prompt:", fontSize = 12.sp, fontWeight = FontWeight.SemiBold)
                    OutlinedTextField(
                        value = systemPrompt,
                        onValueChange = { systemPrompt = it },
                        modifier = Modifier
                            .fillMaxWidth()
                            .height(140.dp)
                    )
                }
            },
            confirmButton = {
                Button(onClick = { showConfigDialog = false }) {
                    Text("Save & Close")
                }
            }
        )
    }
}

private fun stripOuterFence(text: String): String {
    var trimmed = text.trim()
    if (trimmed.startsWith("```")) {
        val firstNewline = trimmed.indexOf('\n')
        if (firstNewline != -1) {
            trimmed = trimmed.substring(firstNewline + 1)
        }
        if (trimmed.endsWith("```")) {
            trimmed = trimmed.dropLast(3).trim()
        }
    }
    return trimmed
}

private fun requestCloudLlm(
    context: Context,
    provider: AndroidLlmProvider,
    model: String,
    apiKey: String,
    systemPrompt: String,
    userPrompt: String
): String {
    val cleanModel = model.trim()
    val cleanKey = apiKey.trim()
    return when (provider) {
        AndroidLlmProvider.Simulated -> AndroidMocksRepository.resolveResponse(context, userPrompt, null, null)
        AndroidLlmProvider.Gemini -> {
            val isVertexKey = cleanKey.startsWith("AQ.")
            val candidateModels = if (cleanModel == "gemini-3.8-flash") listOf(cleanModel) else listOf(cleanModel, "gemini-3.8-flash")
            var lastErr: Exception? = null
            for (m in candidateModels) {
                val endpoints = if (isVertexKey) {
                    listOf(
                        "https://aiplatform.googleapis.com/v1/publishers/google/models/$m:generateContent?key=$cleanKey",
                        "https://generativelanguage.googleapis.com/v1beta/models/$m:generateContent?key=$cleanKey"
                    )
                } else {
                    listOf(
                        "https://generativelanguage.googleapis.com/v1beta/models/$m:generateContent?key=$cleanKey",
                        "https://aiplatform.googleapis.com/v1/publishers/google/models/$m:generateContent?key=$cleanKey"
                    )
                }
                for (endpoint in endpoints) {
                    try {
                        val conn = (URL(endpoint).openConnection() as HttpURLConnection).apply {
                            requestMethod = "POST"
                            connectTimeout = 30000
                            readTimeout = 90000
                            setRequestProperty("Content-Type", "application/json")
                            doOutput = true
                        }
                        val body = JSONObject().apply {
                            put("systemInstruction", JSONObject().put("parts", JSONArray().put(JSONObject().put("text", systemPrompt))))
                            put("contents", JSONArray().put(JSONObject().apply {
                                put("role", "user")
                                put("parts", JSONArray().put(JSONObject().put("text", userPrompt)))
                            }))
                        }
                        OutputStreamWriter(conn.outputStream).use { it.write(body.toString()) }
                        val stream = if (conn.responseCode in 200..299) conn.inputStream else conn.errorStream
                        val text = stream?.bufferedReader()?.readText() ?: ""
                        val json = JSONObject(text)
                        if (json.has("error")) {
                            val errMsg = json.optJSONObject("error")?.optString("message") ?: "Gemini HTTP ${conn.responseCode}"
                            lastErr = IllegalStateException("HTTP ${conn.responseCode} ($m): $errMsg")
                            continue
                        }
                        val parts = json.getJSONArray("candidates")
                            .getJSONObject(0)
                            .getJSONObject("content")
                            .getJSONArray("parts")
                        val nonThought = StringBuilder()
                        val allText = StringBuilder()
                        for (i in 0 until parts.length()) {
                            val p = parts.getJSONObject(i)
                            val t = p.optString("text", "")
                            if (t.isNotEmpty()) {
                                allText.append(t)
                                if (!p.optBoolean("thought", false)) {
                                    nonThought.append(t)
                                }
                            }
                        }
                        val combined = if (nonThought.isNotEmpty()) nonThought.toString() else allText.toString()
                        val cleaned = stripOuterFence(combined)
                        if (cleaned.isNotEmpty()) return cleaned
                    } catch (e: Exception) {
                        lastErr = e
                    }
                }
            }
            throw lastErr ?: IllegalStateException("Could not reach Gemini API with model '$cleanModel'")
        }
        AndroidLlmProvider.OpenAI, AndroidLlmProvider.Ollama -> {
            val endpoint = if (provider == AndroidLlmProvider.Ollama) {
                "http://10.0.2.2:11434/v1/chat/completions"
            } else {
                "https://api.openai.com/v1/chat/completions"
            }
            val conn = (URL(endpoint).openConnection() as HttpURLConnection).apply {
                requestMethod = "POST"
                setRequestProperty("Content-Type", "application/json")
                if (provider == AndroidLlmProvider.OpenAI) {
                    setRequestProperty("Authorization", "Bearer $cleanKey")
                }
                doOutput = true
            }
            val body = JSONObject().apply {
                put("model", cleanModel)
                put("messages", JSONArray().apply {
                    put(JSONObject().put("role", "system").put("content", systemPrompt))
                    put(JSONObject().put("role", "user").put("content", userPrompt))
                })
            }
            OutputStreamWriter(conn.outputStream).use { it.write(body.toString()) }
            val stream = if (conn.responseCode in 200..299) conn.inputStream else conn.errorStream
            val text = stream?.bufferedReader()?.readText() ?: ""
            val json = JSONObject(text)
            if (json.has("error")) {
                val errMsg = json.optJSONObject("error")?.optString("message") ?: "OpenAI HTTP ${conn.responseCode}"
                throw IllegalStateException(errMsg)
            }
            val raw = json.getJSONArray("choices")
                .getJSONObject(0)
                .getJSONObject("message")
                .getString("content")
            stripOuterFence(raw)
        }
        AndroidLlmProvider.Claude -> {
            val conn = (URL("https://api.anthropic.com/v1/messages").openConnection() as HttpURLConnection).apply {
                requestMethod = "POST"
                setRequestProperty("Content-Type", "application/json")
                setRequestProperty("x-api-key", cleanKey)
                setRequestProperty("anthropic-version", "2023-06-01")
                doOutput = true
            }
            val body = JSONObject().apply {
                put("model", cleanModel)
                put("max_tokens", 2048)
                put("system", JSONArray().put(JSONObject().apply {
                    put("type", "text")
                    put("text", systemPrompt)
                    put("cache_control", JSONObject().put("type", "ephemeral"))
                }))
                put("messages", JSONArray().put(JSONObject().put("role", "user").put("content", userPrompt)))
            }
            OutputStreamWriter(conn.outputStream).use { it.write(body.toString()) }
            val stream = if (conn.responseCode in 200..299) conn.inputStream else conn.errorStream
            val text = stream?.bufferedReader()?.readText() ?: ""
            val json = JSONObject(text)
            if (json.has("error")) {
                val errMsg = json.optJSONObject("error")?.optString("message") ?: "Claude HTTP ${conn.responseCode}"
                throw IllegalStateException(errMsg)
            }
            val raw = json.getJSONArray("content")
                .getJSONObject(0)
                .getString("text")
            stripOuterFence(raw)
        }
    }
}

data class AndroidMockStarter(val id: String, val label: String, val prompt: String)
data class AndroidMockActionDef(val action: String, val displayMessage: String, val response: String)
data class AndroidMockScenario(val id: String, val keywords: List<String>, val initialResponse: String, val actions: List<AndroidMockActionDef>)

object AndroidMocksRepository {
    private var startersCache: List<AndroidMockStarter>? = null
    private var scenariosCache: List<AndroidMockScenario>? = null

    fun getStarters(context: Context): List<AndroidMockStarter> {
        ensureLoaded(context)
        return startersCache ?: emptyList()
    }

    fun getActionDisplayMessage(context: Context, action: String, state: MutableMap<String, String>, label: String? = null): String {
        ensureLoaded(context)

        // 1. If @sendMessage was set inside the A-MDUI content (e.g. action:set:sendMessage="..."), use it!
        // Ignore premature string interpolations containing double spaces or empty token artifacts
        val existing = state["sendMessage"]?.trim()
        if (!existing.isNullOrEmpty() && !existing.contains("  ")) {
            return existing
        }

        // 2. Fallback to scenario action displayMessage template if available
        val actLower = action.lowercase()
        scenariosCache?.forEach { sc ->
            sc.actions.forEach { a ->
                if (a.action.lowercase() == actLower) {
                    val interpolated = interpolate(a.displayMessage, state).trim()
                    if (interpolated.isNotEmpty()) {
                        state["sendMessage"] = interpolated
                        return interpolated
                    }
                }
            }
        }

        // 3. When sendMessage is empty, show the button action name
        if (!label.isNullOrBlank() && !label.contains("→")) {
            return label.replace("[", "").replace("]", "").trim()
        }

        val clean = action.replace(Regex("([a-z])([A-Z])"), "$1 $2").replace(Regex("[_-]"), " ").trim()
        return if (clean.isNotEmpty()) clean.replaceFirstChar { it.uppercase() } else "Continue"
    }

    fun resolveResponse(context: Context, userText: String, actionName: String?, actionState: Map<String, String>?): String {
        ensureLoaded(context)
        if (actionName != null && actionState != null) {
            val act = actionName.lowercase()
            scenariosCache?.forEach { sc ->
                sc.actions.forEach { a ->
                    if (a.action.lowercase() == act) {
                        if (act == "submit") {
                            if (sc.id == "natal_chart" && (actionState.containsKey("dob") || actionState.containsKey("place_of_birth"))) {
                                return interpolate(a.response, actionState)
                            }
                            if (sc.id == "tech_store" && (actionState.containsKey("selectedProduct") || actionState.containsKey("qty"))) {
                                return interpolate(a.response, actionState)
                            }
                            if (sc.id == "account_signup" && (actionState.containsKey("workEmail") || actionState.containsKey("accountType"))) {
                                return interpolate(a.response, actionState)
                            }
                            if (sc.id == "doctor_appointment" && (actionState.containsKey("doctor") || actionState.containsKey("slot"))) {
                                return interpolate(a.response, actionState)
                            }
                            if (sc.id == "saas_telemetry" && (actionState.containsKey("region") || actionState.containsKey("nodes"))) {
                                return interpolate(a.response, actionState)
                            }
                        } else {
                            return interpolate(a.response, actionState)
                        }
                    }
                }
            }
            val summary = actionState.entries.sortedBy { it.key }.joinToString("\n") { "- **${it.key}**: `${it.value}`" }
            return """
                ::: positiveCard
                ### ✅ Action Processed: `$actionName`
                ${if (summary.isEmpty()) "- Status: Verified" else summary}
                :::
            """.trimIndent()
        }

        val lower = userText.lowercase()
        scenariosCache?.forEach { sc ->
            if (sc.keywords.any { lower.contains(it) }) {
                return sc.initialResponse
            }
        }
        return scenariosCache?.firstOrNull()?.initialResponse ?: """
            ::: card
            ### 🤖 A-MDUI Assistant Ready
            Type any prompt to generate native UI components.
            :::
        """.trimIndent()
    }

    private fun interpolate(template: String, state: Map<String, String>): String {
        val regex = Regex("""\{\{\s*([a-zA-Z0-9_]+)(\|([^}]+))?\s*\}\}""")
        return regex.replace(template) { m ->
            val key = m.groupValues[1]
            val defVal = if (m.groupValues.size >= 4) m.groupValues[3] else ""
            val raw = state[key]?.trim()
            if (!raw.isNullOrEmpty()) raw else defVal
        }
    }

    private fun ensureLoaded(context: Context) {
        if (startersCache != null && scenariosCache != null) return
        try {
            val jsonStr = context.assets.open("mdui/mocks.json").bufferedReader().use { it.readText() }
            val root = JSONObject(jsonStr)
            val startersArr = root.optJSONArray("starters")
            val startersList = mutableListOf<AndroidMockStarter>()
            if (startersArr != null) {
                for (i in 0 until startersArr.length()) {
                    val s = startersArr.getJSONObject(i)
                    startersList.add(
                        AndroidMockStarter(
                            id = s.optString("id"),
                            label = s.optString("label"),
                            prompt = s.optString("prompt")
                        )
                    )
                }
            }
            startersCache = startersList

            val scenariosArr = root.optJSONArray("scenarios")
            val scenariosList = mutableListOf<AndroidMockScenario>()
            if (scenariosArr != null) {
                for (i in 0 until scenariosArr.length()) {
                    val sc = scenariosArr.getJSONObject(i)
                    val kwArr = sc.optJSONArray("keywords")
                    val kwList = mutableListOf<String>()
                    if (kwArr != null) {
                        for (k in 0 until kwArr.length()) kwList.add(kwArr.getString(k))
                    }
                    val actArr = sc.optJSONArray("actions")
                    val actList = mutableListOf<AndroidMockActionDef>()
                    if (actArr != null) {
                        for (a in 0 until actArr.length()) {
                            val actObj = actArr.getJSONObject(a)
                            actList.add(
                                AndroidMockActionDef(
                                    action = actObj.optString("action"),
                                    displayMessage = actObj.optString("displayMessage"),
                                    response = actObj.optString("response")
                                )
                            )
                        }
                    }
                    scenariosList.add(
                        AndroidMockScenario(
                            id = sc.optString("id"),
                            keywords = kwList,
                            initialResponse = sc.optString("initialResponse"),
                            actions = actList
                        )
                    )
                }
            }
            scenariosCache = scenariosList
        } catch (_: Exception) {
            startersCache = listOf(
                AndroidMockStarter("flight_booking", "✈️ Flight Booking", "Book a flight to Tokyo for 2 passengers with cabin upgrades"),
                AndroidMockStarter("tech_store", "🛍️ Tech Store", "Show a tech store with filterable products and express checkout"),
                AndroidMockStarter("account_signup", "🔐 Account Signup", "Create a multi-step account registration form with Personal and Business EIN validation"),
                AndroidMockStarter("saas_telemetry", "📊 SaaS Telemetry", "Generate a SaaS executive revenue and P99 latency dashboard with charts")
            )
            scenariosCache = emptyList()
        }
    }
}
