import Foundation
import AVFoundation
import CoreGraphics
import CoreText
import AppKit

print("=== A-MDUI Explainer Video Generator (Frame-Perfect Statement Sync & Christopher Neural Voice) ===")

struct StatementItem {
    let bullet: String
    let voiceText: String
}

struct SceneItem {
    let act: String
    let title: String
    let statements: [StatementItem]
}

struct ScheduledStatement {
    let sceneIdx: Int
    let stmtIdx: Int
    let startSec: Double
    let endSec: Double
    let duration: Double
}

let scenes: [SceneItem] = [
    // ACT 1
    SceneItem(
        act: "ACT 1: THE AI HARNESS DILEMMA",
        title: "Trillion-Parameter Models · 1980s Text Terminals",
        statements: [
            StatementItem(
                bullet: "AI agents can write software, analyze repos, and solve complex problems.",
                voiceText: "We are living through the greatest explosion of artificial intelligence in history. Models with trillions of parameters can write software and plan complex logistics."
            ),
            StatementItem(
                bullet: "Yet they communicate with users through inert, black-and-white text walls.",
                voiceText: "Yet they still communicate with users through an inert text terminal, dumping long walls of prose that demand repetitive typing."
            ),
            StatementItem(
                bullet: "Asking users to 'Type 1 for Standard, Type 2 for Pro' creates friction.",
                voiceText: "When an agent needs you to make a choice or fill a form, asking you to type one for standard or type two for pro creates massive cognitive friction."
            ),
            StatementItem(
                bullet: "Humans decide through visual, tactile interfaces: toggles, sliders, and wizards.",
                voiceText: "Humans decide through visual, tactile interfaces: toggles, sliders, and wizards. Why is our most advanced technology still speaking like a command-line prompt?"
            )
        ]
    ),
    
    // ACT 2
    SceneItem(
        act: "ACT 2: HOW EXISTING HARNESSES SOLVE THE PROBLEM",
        title: "Four Industry Approaches & Their Architectural Trade-offs",
        statements: [
            StatementItem(
                bullet: "1. Tool-Bound HTML in Sandboxed Iframes (MCP Apps): WebViews add memory, host fragmentation & strict CSP friction.",
                voiceText: "Across the industry today, AI harnesses solve interactive UI in four main ways, each with distinct architectural trade-offs. First, tool-bound HTML resources in sandboxed iframes, like MCP apps: mounting pre-authored HTML templates inside WebViews adds memory overhead, causes host fragmentation, and battles strict CSP boundaries."
            ),
            StatementItem(
                bullet: "2. On-the-Fly Code Generation (Claude Artifacts / React): Token & latency bloat, runtime fragility & security overhead.",
                voiceText: "Second, on-the-fly code generation in sandboxed frames, like Clawd Artifacts and generative React: generating full UI code on every turn burns high token counts, delays render latency, and introduces runtime sandbox fragility."
            ),
            StatementItem(
                bullet: "3. Declarative JSON Component Trees (A2UI, Adaptive Cards): Rigid catalog ceiling, bulky schemas & high client maintenance.",
                voiceText: "Third, declarative JSON component trees mapped to native widgets, like A2UI and Adaptive Cards: emitting JSON payloads hits a rigid catalog ceiling and produces bulky schemas that are heavy to stream line-by-line."
            ),
            StatementItem(
                bullet: "4. Fixed Host-Owned Widgets (Controlled UI): Pre-built components offer rigid, locked layouts & slow iteration cycles.",
                voiceText: "And fourth, fixed host-owned widgets triggered by tool calls: pre-building hardcoded components gives the AI completely locked layouts and requires shipping application code for every new workflow."
            )
        ]
    ),
    
    // ACT 3: PROBLEM STATEMENT - NEED UNIVERSAL PROTOCOL
    SceneItem(
        act: "ACT 3: WHAT IS MISSING IN THE REAL WORLD?",
        title: "A Universal, Lightweight UI Protocol",
        statements: [
            StatementItem(
                bullet: "Universal Protocol: A shared, open standard across all AI platforms and agent harnesses.",
                voiceText: "What is missing in the real world is a universal UI protocol. Today, platforms are caught between heavy code execution and rigid, non-standard workarounds. We need a shared, open standard that any AI harness can immediately interpret."
            ),
            StatementItem(
                bullet: "Minimal Token Footprint: Streams at the raw speed and low cost of plain Markdown text.",
                voiceText: "This protocol must have minimal token overhead. It must stream near the velocity and low cost of plain text, eliminating the massive boilerplate of generated JavaScript or deeply nested JSON."
            ),
            StatementItem(
                bullet: "Pure Declarative Security: No untrusted scripts, no DOM eval, and no sandbox isolation penalty.",
                voiceText: "It must provide pure declarative security: no untrusted scripts, no DOM eval, and no sandbox isolation penalty, enabling seamless in-process rendering across host environments."
            ),
            StatementItem(
                bullet: "Closed Feedback Loop: Delivers typed state back to the agent, eliminating conversational friction.",
                voiceText: "And it must provide a closed bidirectional loop, delivering structured, typed state back to the AI without prompt ambiguity. An open, lightweight standard is the critical missing foundation."
            )
        ]
    ),
    
    // ACT 4: THE A-MDUI SOLUTION
    SceneItem(
        act: "ACT 4: THE A-MDUI SOLUTION",
        title: "Symmetric Sigils, 2-Layer AST & Multi-Platform UI",
        statements: [
            StatementItem(
                bullet: "3-Character Sigils: ::: containers, ??? inputs, ||| conditionals, !!! actions.",
                voiceText: "Meet A-M-D-U-I: Application Markdown UI. Instead of six hundred lines of React boilerplate, A-M-D-U-I uses line-anchored, three-character sigils: triple colons for containers, triple question marks for inputs, triple vertical bars for conditionals, and triple exclamation marks for actions."
            ),
            StatementItem(
                bullet: "Ultra-Compact: Entire interactive form streams in just 45 tokens.",
                voiceText: "An entire interactive consultation form streams in just forty-five tokens. Reactive inputs, dynamic conditional branches, and actions render immediately without token bloat."
            ),
            StatementItem(
                bullet: "2-Layer AST: Decoupled parse-time Block AST vs native RenderNode.",
                voiceText: "Under the hood, a decoupled two-layer AST separates structural streaming from styling, compiling line-by-line while tokens are still arriving from the model."
            ),
            StatementItem(
                bullet: "Multi-Platform: Native SwiftUI (iOS), Jetpack Compose (Android), Web Components.",
                voiceText: "On iOS, it compiles into native SwiftUI. On Android, into Jetpack Compose. And inside AI IDEs, into secure Web Components that inherit your active theme and font scale."
            )
        ]
    ),
    
    // ACT 5: THE CLOSED LOOP
    SceneItem(
        act: "ACT 5: GRAMMAR CONSTRAINTS & THE CLOSED LOOP",
        title: "GCD Grammars & Syntactic Validity",
        statements: [
            StatementItem(
                bullet: "Grammar-Constrained Decoding: Eliminates syntax hallucinations via formal CFGs.",
                voiceText: "With formal Context-Free Grammars for XGrammar and llama dot c-p-p, inference engines mathematically guarantee syntactic validity at the token sampling layer, preventing malformed UI before tokens ever reach the screen."
            ),
            StatementItem(
                bullet: "XGrammar EBNF (vLLM, SGLang) & llama.cpp GBNF (llama.cpp, Ollama).",
                voiceText: "Whether running in production on v-L-L-M and S-G-Lang, or locally on Oh-llama and llama dot c-p-p, A-M-D-U-I guarantees grammar compliance directly at inference time."
            ),
            StatementItem(
                bullet: "Closed Interaction Loop: [USER_UI_ACTION] delivers typed state back to AI.",
                voiceText: "When you tap a button or toggle a control, the harness delivers a typed User U-I Action payload with complete state back to the agent, closing the interaction loop."
            ),
            StatementItem(
                bullet: "One Document · Three Native Platforms · Zero Rebuilds.",
                voiceText: "One document. Three native platforms. Zero rebuilds. Stop chatting with a 1980s terminal. Build the future with A-M-D-U-I."
            )
        ]
    )
]

let tempDir = URL(fileURLWithPath: "/tmp/amdui_video_build")
try? FileManager.default.removeItem(at: tempDir)
try? FileManager.default.createDirectory(at: tempDir, withIntermediateDirectories: true)

var scheduledStatements: [ScheduledStatement] = []
var currentTime = 0.0

let comp = AVMutableComposition()
let compAudioTrack = comp.addMutableTrack(withMediaType: .audio, preferredTrackID: kCMPersistentTrackID_Invalid)!

print("\n--- 1. Synthesizing Per-Statement Audio (en-US-ChristopherNeural from amdui_story_video.mp4) ---")
for (sIdx, scene) in scenes.enumerated() {
    print("\n[Act \(sIdx + 1)] \(scene.title)")
    for (stmtIdx, stmt) in scene.statements.enumerated() {
        let mp3URL = tempDir.appendingPathComponent("stmt_\(sIdx)_\(stmtIdx).mp3")
        let m4aURL = tempDir.appendingPathComponent("stmt_\(sIdx)_\(stmtIdx).m4a")
        
        let process = Process()
        process.executableURL = URL(fileURLWithPath: "/Users/anand/Library/Python/3.9/bin/edge-tts")
        process.arguments = ["--voice", "en-US-ChristopherNeural", "--text", stmt.voiceText, "--write-media", mp3URL.path]
        try process.run()
        process.waitUntilExit()
        
        let convProcess = Process()
        convProcess.executableURL = URL(fileURLWithPath: "/usr/bin/afconvert")
        convProcess.arguments = ["-f", "m4af", "-d", "aac", mp3URL.path, m4aURL.path]
        try convProcess.run()
        convProcess.waitUntilExit()
        
        let asset = AVURLAsset(url: m4aURL)
        let rawDur = CMTimeGetSeconds(asset.duration)
        let paddedDur = rawDur + 0.35
        
        let item = ScheduledStatement(
            sceneIdx: sIdx,
            stmtIdx: stmtIdx,
            startSec: currentTime,
            endSec: currentTime + paddedDur,
            duration: paddedDur
        )
        scheduledStatements.append(item)
        
        if let assetTrack = asset.tracks(withMediaType: .audio).first {
            let timeRange = CMTimeRange(start: .zero, duration: asset.duration)
            let insertCMTime = CMTime(seconds: currentTime, preferredTimescale: 600)
            try compAudioTrack.insertTimeRange(timeRange, of: assetTrack, at: insertCMTime)
        }
        
        print("  ✓ Stmt \(stmtIdx + 1): \(String(format: "%.2f", rawDur))s [Range: \(String(format: "%.2f", item.startSec))s – \(String(format: "%.2f", item.endSec))s]")
        currentTime += paddedDur
    }
}

let totalDuration = currentTime
print("\nTotal Frame-Perfect Video Duration: \(String(format: "%.2f", totalDuration))s (\(Int(totalDuration / 60))m \(Int(totalDuration.truncatingRemainder(dividingBy: 60)))s)")

print("\n--- 2. Exporting Master Audio Track ---")
let combinedAudioURL = tempDir.appendingPathComponent("combined_audio.m4a")
let exportSession = AVAssetExportSession(asset: comp, presetName: AVAssetExportPresetAppleM4A)!
exportSession.outputURL = combinedAudioURL
exportSession.outputFileType = .m4a
let audioSema = DispatchSemaphore(value: 0)
exportSession.exportAsynchronously {
    audioSema.signal()
}
audioSema.wait()
print("Master audio track assembled with 20 synchronized statement cues.")

print("\n--- 3. Rendering Statement-Synchronized Visual Frames (H.264 Full HD) ---")
let rawVideoURL = tempDir.appendingPathComponent("raw_video.mp4")
try? FileManager.default.removeItem(at: rawVideoURL)

let writer = try AVAssetWriter(outputURL: rawVideoURL, fileType: .mp4)
let videoSettings: [String: Any] = [
    AVVideoCodecKey: AVVideoCodecType.h264,
    AVVideoWidthKey: 1920,
    AVVideoHeightKey: 1080,
    AVVideoCompressionPropertiesKey: [
        AVVideoAverageBitRateKey: 9_000_000,
        AVVideoProfileLevelKey: AVVideoProfileLevelH264HighAutoLevel
    ]
]
let writerInput = AVAssetWriterInput(mediaType: .video, outputSettings: videoSettings)
writerInput.expectsMediaDataInRealTime = false

let bufferAttributes: [String: Any] = [
    kCVPixelBufferPixelFormatTypeKey as String: Int(kCVPixelFormatType_32ARGB),
    kCVPixelBufferWidthKey as String: 1920,
    kCVPixelBufferHeightKey as String: 1080,
    kCVPixelBufferCGImageCompatibilityKey as String: true,
    kCVPixelBufferCGBitmapContextCompatibilityKey as String: true
]
let adaptor = AVAssetWriterInputPixelBufferAdaptor(assetWriterInput: writerInput, sourcePixelBufferAttributes: bufferAttributes)

writer.add(writerInput)
writer.startWriting()
writer.startSession(atSourceTime: .zero)

// Drawing Helpers
func drawRoundedRect(ctx: CGContext, rect: CGRect, radius: CGFloat, fillColor: CGColor?, strokeColor: CGColor? = nil, lineWidth: CGFloat = 1.0) {
    ctx.saveGState()
    let path = CGPath(roundedRect: rect, cornerWidth: radius, cornerHeight: radius, transform: nil)
    if let f = fillColor {
        ctx.setFillColor(f)
        ctx.addPath(path)
        ctx.fillPath()
    }
    if let s = strokeColor {
        ctx.setStrokeColor(s)
        ctx.setLineWidth(lineWidth)
        ctx.addPath(path)
        ctx.strokePath()
    }
    ctx.restoreGState()
}

func drawText(ctx: CGContext, text: String, point: CGPoint, font: NSFont, color: NSColor) {
    let attrs: [NSAttributedString.Key: Any] = [
        .font: font,
        .foregroundColor: color
    ]
    let attrStr = NSAttributedString(string: text, attributes: attrs)
    let line = CTLineCreateWithAttributedString(attrStr)
    ctx.saveGState()
    ctx.textPosition = point
    CTLineDraw(line, ctx)
    ctx.restoreGState()
}

func drawWrappedText(ctx: CGContext, text: String, rect: CGRect, font: NSFont, color: NSColor, lineSpacing: CGFloat = 4.0) {
    let pStyle = NSMutableParagraphStyle()
    pStyle.lineBreakMode = .byWordWrapping
    pStyle.lineSpacing = lineSpacing
    let attrs: [NSAttributedString.Key: Any] = [
        .font: font,
        .foregroundColor: color,
        .paragraphStyle: pStyle
    ]
    let attrStr = NSAttributedString(string: text, attributes: attrs)
    let framesetter = CTFramesetterCreateWithAttributedString(attrStr)
    let path = CGPath(rect: rect, transform: nil)
    let frame = CTFramesetterCreateFrame(framesetter, CFRangeMake(0, attrStr.length), path, nil)
    
    ctx.saveGState()
    CTFrameDraw(frame, ctx)
    ctx.restoreGState()
}

// Right Column: Statement-Synchronized Visual UI Renderer
func renderVisualUI(ctx: CGContext, sceneIdx: Int, activePtIdx: Int, rect: CGRect, timeSec: Double) {
    drawRoundedRect(ctx: ctx, rect: rect, radius: 18, fillColor: CGColor(red: 0.08, green: 0.11, blue: 0.17, alpha: 0.95), strokeColor: CGColor(red: 0.22, green: 0.32, blue: 0.48, alpha: 0.9), lineWidth: 1.5)
    
    // Top Bar inside Right Card
    let topBarRect = CGRect(x: rect.origin.x, y: rect.origin.y + rect.height - 48, width: rect.width, height: 48)
    drawRoundedRect(ctx: ctx, rect: topBarRect, radius: 18, fillColor: CGColor(red: 0.06, green: 0.08, blue: 0.13, alpha: 1.0), strokeColor: nil)
    
    let dotColors: [CGColor] = [
        CGColor(red: 1.0, green: 0.36, blue: 0.33, alpha: 1.0),
        CGColor(red: 1.0, green: 0.75, blue: 0.25, alpha: 1.0),
        CGColor(red: 0.24, green: 0.85, blue: 0.45, alpha: 1.0)
    ]
    for (dIdx, dCol) in dotColors.enumerated() {
        let dotR = CGRect(x: topBarRect.origin.x + 20 + CGFloat(dIdx * 18), y: topBarRect.origin.y + 17, width: 12, height: 12)
        drawRoundedRect(ctx: ctx, rect: dotR, radius: 6, fillColor: dCol, strokeColor: nil)
    }
    
    let subTitles = [
        "ACT 1: THE INERT HARNESS BOTTLENECK",
        "ACT 2: FOUR INDUSTRY APPROACHES",
        "ACT 3: THE INDUSTRY VOID (LIGHTWEIGHT STANDARD)",
        "ACT 4: THE A-MDUI SPECIFICATION & SYNTAX",
        "ACT 5: GRAMMARS & THE CLOSED LOOP"
    ]
    drawText(ctx: ctx, text: subTitles[sceneIdx], point: CGPoint(x: topBarRect.origin.x + 90, y: topBarRect.origin.y + 16), font: NSFont.monospacedSystemFont(ofSize: 13, weight: .bold), color: NSColor(red: 0.45, green: 0.75, blue: 1.0, alpha: 1.0))
    
    let badgeText = "STATEMENT \(activePtIdx + 1) OF 4"
    let badgeR = CGRect(x: topBarRect.origin.x + topBarRect.width - 150, y: topBarRect.origin.y + 12, width: 130, height: 24)
    drawRoundedRect(ctx: ctx, rect: badgeR, radius: 6, fillColor: CGColor(red: 0.15, green: 0.25, blue: 0.42, alpha: 0.8), strokeColor: nil)
    drawText(ctx: ctx, text: badgeText, point: CGPoint(x: badgeR.origin.x + 12, y: badgeR.origin.y + 6), font: NSFont.boldSystemFont(ofSize: 11), color: NSColor.white)
    
    let innerRect = CGRect(x: rect.origin.x + 20, y: rect.origin.y + 20, width: rect.width - 40, height: rect.height - 85)
    
    switch sceneIdx {
    case 0: // ACT 1
        switch activePtIdx {
        case 0:
            drawRoundedRect(ctx: ctx, rect: CGRect(x: innerRect.origin.x + 84, y: innerRect.origin.y + 100, width: innerRect.width - 168, height: 420), radius: 14, fillColor: CGColor(red: 0.04, green: 0.06, blue: 0.10, alpha: 1.0), strokeColor: CGColor(red: 0.2, green: 0.5, blue: 0.8, alpha: 0.6), lineWidth: 1.5)
            drawText(ctx: ctx, text: "AI HARNESS CORE: TRILLION PARAMETERS", point: CGPoint(x: innerRect.origin.x + 114, y: innerRect.origin.y + 480), font: NSFont.boldSystemFont(ofSize: 17), color: NSColor(red: 0.4, green: 0.8, blue: 1.0, alpha: 1.0))
            let capabilities = [
                ("Autonomous Coding", "Refactors multi-file repos, fixes edge-case bugs"),
                ("Strategic Planning", "Decomposes complex goals into multi-agent pipelines"),
                ("Formal Verification", "Validates proofs, types, and mathematical models"),
                ("Cross-Tool Tooling", "Executes shell tasks, runs tests, invokes APIs")
            ]
            for (cIdx, (ctitle, cdesc)) in capabilities.enumerated() {
                let cy = innerRect.origin.y + 390 - CGFloat(cIdx * 75)
                let cBox = CGRect(x: innerRect.origin.x + 114, y: cy, width: innerRect.width - 228, height: 60)
                drawRoundedRect(ctx: ctx, rect: cBox, radius: 8, fillColor: CGColor(red: 0.08, green: 0.12, blue: 0.20, alpha: 1.0), strokeColor: nil)
                drawText(ctx: ctx, text: "✦ \(ctitle)", point: CGPoint(x: cBox.origin.x + 16, y: cBox.origin.y + 34), font: NSFont.boldSystemFont(ofSize: 16), color: NSColor.white)
                drawText(ctx: ctx, text: cdesc, point: CGPoint(x: cBox.origin.x + 16, y: cBox.origin.y + 12), font: NSFont.systemFont(ofSize: 14), color: NSColor(white: 0.7, alpha: 1.0))
            }
            drawText(ctx: ctx, text: "Immense reasoning capability trapped inside legacy terminals.", point: CGPoint(x: innerRect.origin.x + 114, y: innerRect.origin.y + 60), font: NSFont.boldSystemFont(ofSize: 15), color: NSColor(red: 1.0, green: 0.6, blue: 0.3, alpha: 1.0))
            
        case 1:
            drawRoundedRect(ctx: ctx, rect: CGRect(x: innerRect.origin.x + 84, y: innerRect.origin.y + 80, width: innerRect.width - 168, height: 460), radius: 14, fillColor: CGColor(red: 0.03, green: 0.04, blue: 0.06, alpha: 1.0), strokeColor: CGColor(red: 0.3, green: 0.3, blue: 0.3, alpha: 0.8), lineWidth: 1.5)
            drawText(ctx: ctx, text: "THE INERT TEXT TERMINAL REALITY", point: CGPoint(x: innerRect.origin.x + 114, y: innerRect.origin.y + 495), font: NSFont.monospacedSystemFont(ofSize: 16, weight: .bold), color: NSColor(red: 0.8, green: 0.8, blue: 0.8, alpha: 1.0))
            let monoCode = """
            $ agent-run --interactive
            [AGENT]: I have located 4 available time slots for your
                     dental cleaning. Here is what is open:
            
                     1) Tuesday, Nov 24 at 09:00 AM (Dr. Smith)
                     2) Tuesday, Nov 24 at 02:00 PM (Dr. Davis)
                     3) Wednesday, Nov 25 at 11:30 AM (Dr. Smith)
                     4) Friday, Nov 27 at 04:00 PM (Dr. Lee)
            
            [AGENT]: Please type the number of your choice, or type
                     'reschedule' to search a different week.
            > _
            """
            drawWrappedText(ctx: ctx, text: monoCode, rect: CGRect(x: innerRect.origin.x + 114, y: innerRect.origin.y + 170, width: innerRect.width - 228, height: 310), font: NSFont.monospacedSystemFont(ofSize: 15, weight: .regular), color: NSColor(red: 0.3, green: 0.9, blue: 0.4, alpha: 1.0), lineSpacing: 5.0)
            drawText(ctx: ctx, text: "✖ High cognitive load · Inert wall of text · 1980s CLI paradigm", point: CGPoint(x: innerRect.origin.x + 114, y: innerRect.origin.y + 105), font: NSFont.boldSystemFont(ofSize: 15), color: NSColor(red: 1.0, green: 0.4, blue: 0.4, alpha: 1.0))
            
        case 2:
            drawRoundedRect(ctx: ctx, rect: CGRect(x: innerRect.origin.x + 84, y: innerRect.origin.y + 80, width: innerRect.width - 168, height: 460), radius: 14, fillColor: CGColor(red: 0.08, green: 0.05, blue: 0.05, alpha: 1.0), strokeColor: CGColor(red: 0.8, green: 0.3, blue: 0.3, alpha: 0.8), lineWidth: 1.5)
            drawText(ctx: ctx, text: "FRICTION OF MANUAL PROMPT-AND-TYPE", point: CGPoint(x: innerRect.origin.x + 114, y: innerRect.origin.y + 495), font: NSFont.boldSystemFont(ofSize: 18), color: NSColor(red: 1.0, green: 0.4, blue: 0.4, alpha: 1.0))
            drawRoundedRect(ctx: ctx, rect: CGRect(x: innerRect.origin.x + 84, y: innerRect.origin.y + 340, width: innerRect.width - 168, height: 110), radius: 12, fillColor: CGColor(red: 0.13, green: 0.16, blue: 0.22, alpha: 1.0), strokeColor: CGColor(red: 0.7, green: 0.3, blue: 0.3, alpha: 1.0), lineWidth: 1.5)
            drawWrappedText(ctx: ctx, text: "User typing: \"Option 2 please... wait actually can I do 9am on Tuesday instead? Also insurance is Blue Cross ID 849201...\"", rect: CGRect(x: innerRect.origin.x + 96, y: innerRect.origin.y + 345, width: innerRect.width - 192, height: 95), font: NSFont.systemFont(ofSize: 17, weight: .regular), color: NSColor.white)
            
            drawRoundedRect(ctx: ctx, rect: CGRect(x: innerRect.origin.x + 84, y: innerRect.origin.y + 150, width: innerRect.width - 168, height: 160), radius: 12, fillColor: CGColor(red: 0.12, green: 0.07, blue: 0.07, alpha: 1.0), strokeColor: CGColor(red: 0.8, green: 0.2, blue: 0.2, alpha: 0.7))
            drawText(ctx: ctx, text: "HUMAN EXPERIENCE BREAKDOWN:", point: CGPoint(x: innerRect.origin.x + 104, y: innerRect.origin.y + 270), font: NSFont.boldSystemFont(ofSize: 16), color: NSColor(red: 1.0, green: 0.4, blue: 0.4, alpha: 1.0))
            drawText(ctx: ctx, text: "✖ 130 keystrokes typed on a tiny glass keyboard", point: CGPoint(x: innerRect.origin.x + 104, y: innerRect.origin.y + 235), font: NSFont.systemFont(ofSize: 16, weight: .medium), color: NSColor.white)
            drawText(ctx: ctx, text: "✖ High typo rate & invalid membership formats", point: CGPoint(x: innerRect.origin.x + 104, y: innerRect.origin.y + 200), font: NSFont.systemFont(ofSize: 16, weight: .medium), color: NSColor.white)
            drawText(ctx: ctx, text: "✖ User abandons workflow out of fatigue", point: CGPoint(x: innerRect.origin.x + 104, y: innerRect.origin.y + 165), font: NSFont.systemFont(ofSize: 16, weight: .medium), color: NSColor.white)
            
        default: // Statement 3: TACTILE VISUAL INTERFACE (PERFECTLY CENTERED SEGMENTS)
            drawRoundedRect(ctx: ctx, rect: CGRect(x: innerRect.origin.x + 40, y: innerRect.origin.y + 80, width: innerRect.width - 80, height: 460), radius: 20, fillColor: CGColor(red: 0.06, green: 0.10, blue: 0.18, alpha: 1.0), strokeColor: CGColor(red: 0.20, green: 0.65, blue: 0.95, alpha: 0.9), lineWidth: 2)
            drawText(ctx: ctx, text: "WHAT HUMANS NATURALLY EXPECT & NEED", point: CGPoint(x: innerRect.origin.x + 70, y: innerRect.origin.y + 495), font: NSFont.boldSystemFont(ofSize: 18), color: NSColor(red: 0.35, green: 0.85, blue: 0.98, alpha: 1.0))
            
            // Segmented Buttons Mockup (Perfect mathematical layout)
            drawText(ctx: ctx, text: "Select Service:", point: CGPoint(x: innerRect.origin.x + 70, y: innerRect.origin.y + 445), font: NSFont.boldSystemFont(ofSize: 16), color: NSColor.white)
            let segRect = CGRect(x: innerRect.origin.x + 70, y: innerRect.origin.y + 390, width: innerRect.width - 140, height: 46)
            drawRoundedRect(ctx: ctx, rect: segRect, radius: 10, fillColor: CGColor(red: 0.10, green: 0.14, blue: 0.22, alpha: 1.0), strokeColor: CGColor(red: 0.2, green: 0.28, blue: 0.4, alpha: 0.8), lineWidth: 1.0)
            
            let segItems = ["General", "★ Dentist (Selected)", "Optometry"]
            let numSegs = CGFloat(segItems.count)
            let segW = (segRect.width - 8) / numSegs
            for (sIdx, sTitle) in segItems.enumerated() {
                let sBox = CGRect(x: segRect.origin.x + 4 + CGFloat(sIdx) * segW, y: segRect.origin.y + 4, width: segW - 4, height: segRect.height - 8)
                let isSelected = sIdx == 1
                if isSelected {
                    drawRoundedRect(ctx: ctx, rect: sBox, radius: 8, fillColor: CGColor(red: 0.15, green: 0.45, blue: 0.90, alpha: 1.0), strokeColor: CGColor(red: 0.4, green: 0.7, blue: 1.0, alpha: 0.9), lineWidth: 1.0)
                } else {
                    drawRoundedRect(ctx: ctx, rect: sBox, radius: 8, fillColor: CGColor(red: 0.06, green: 0.09, blue: 0.15, alpha: 0.6), strokeColor: nil)
                }
                let textFont = isSelected ? NSFont.boldSystemFont(ofSize: 15) : NSFont.systemFont(ofSize: 15, weight: .medium)
                let textColor = isSelected ? NSColor.white : NSColor(white: 0.75, alpha: 1.0)
                let textSize = (sTitle as NSString).size(withAttributes: [.font: textFont])
                let textX = sBox.origin.x + (sBox.width - textSize.width) / 2.0
                let textY = sBox.origin.y + (sBox.height - textSize.height) / 2.0 + 1
                drawText(ctx: ctx, text: sTitle, point: CGPoint(x: textX, y: textY), font: textFont, color: textColor)
            }
            
            // Available Times Pills (Centered layout)
            drawText(ctx: ctx, text: "Available Times:", point: CGPoint(x: innerRect.origin.x + 70, y: innerRect.origin.y + 345), font: NSFont.boldSystemFont(ofSize: 16), color: NSColor.white)
            let pills = ["09:00 AM", "02:00 PM (Selected)", "04:30 PM"]
            let pillGap: CGFloat = 12
            let pillW = (innerRect.width - 140 - CGFloat(pills.count - 1) * pillGap) / CGFloat(pills.count)
            for (pIdx, pText) in pills.enumerated() {
                let pRect = CGRect(x: innerRect.origin.x + 70 + CGFloat(pIdx) * (pillW + pillGap), y: innerRect.origin.y + 290, width: pillW, height: 42)
                let isSel = pIdx == 1
                drawRoundedRect(ctx: ctx, rect: pRect, radius: 8, fillColor: isSel ? CGColor(red: 0.15, green: 0.45, blue: 0.85, alpha: 0.9) : CGColor(red: 0.10, green: 0.14, blue: 0.22, alpha: 1.0), strokeColor: isSel ? CGColor(red: 0.4, green: 0.7, blue: 1.0, alpha: 1.0) : CGColor(red: 0.2, green: 0.28, blue: 0.4, alpha: 0.6), lineWidth: 1.0)
                let pFont = isSel ? NSFont.boldSystemFont(ofSize: 14) : NSFont.systemFont(ofSize: 14, weight: .medium)
                let pColor = isSel ? NSColor.white : NSColor(white: 0.8, alpha: 1.0)
                let pSize = (pText as NSString).size(withAttributes: [.font: pFont])
                let pX = pRect.origin.x + (pRect.width - pSize.width) / 2.0
                let pY = pRect.origin.y + (pRect.height - pSize.height) / 2.0 + 1
                drawText(ctx: ctx, text: pText, point: CGPoint(x: pX, y: pY), font: pFont, color: pColor)
            }
            
            // Primary Confirm Button
            let btnRect = CGRect(x: innerRect.origin.x + 70, y: innerRect.origin.y + 195, width: innerRect.width - 140, height: 55)
            drawRoundedRect(ctx: ctx, rect: btnRect, radius: 12, fillColor: CGColor(red: 0.18, green: 0.65, blue: 0.40, alpha: 1.0), strokeColor: CGColor(red: 0.3, green: 0.85, blue: 0.55, alpha: 0.8), lineWidth: 1.5)
            let btnText = "Confirm Appointment (1-Tap Action)"
            let btnFont = NSFont.boldSystemFont(ofSize: 18)
            let btnSize = (btnText as NSString).size(withAttributes: [.font: btnFont])
            let btnX = btnRect.origin.x + (btnRect.width - btnSize.width) / 2.0
            let btnY = btnRect.origin.y + (btnRect.height - btnSize.height) / 2.0 + 1
            drawText(ctx: ctx, text: btnText, point: CGPoint(x: btnX, y: btnY), font: btnFont, color: NSColor.white)
            
            drawText(ctx: ctx, text: "✓ Direct 1-tap decision · Instant visual feedback · Pure structured state", point: CGPoint(x: innerRect.origin.x + 70, y: innerRect.origin.y + 120), font: NSFont.boldSystemFont(ofSize: 15), color: NSColor(red: 0.4, green: 0.9, blue: 0.6, alpha: 1.0))
        }
        
    case 1: // ACT 2
        switch activePtIdx {
        case 0:
            drawRoundedRect(ctx: ctx, rect: CGRect(x: innerRect.origin.x, y: innerRect.origin.y + 80, width: innerRect.width, height: 460), radius: 14, fillColor: CGColor(red: 0.06, green: 0.08, blue: 0.14, alpha: 1.0), strokeColor: CGColor(red: 0.25, green: 0.55, blue: 0.90, alpha: 0.8), lineWidth: 1.5)
            drawText(ctx: ctx, text: "1. TOOL-BOUND HTML IN IFRAMES (e.g. MCP APPS)", point: CGPoint(x: innerRect.origin.x + 24, y: innerRect.origin.y + 495), font: NSFont.boldSystemFont(ofSize: 18), color: NSColor(red: 0.35, green: 0.75, blue: 1.0, alpha: 1.0))
            
            let flowBox = CGRect(x: innerRect.origin.x + 24, y: innerRect.origin.y + 360, width: innerRect.width - 48, height: 110)
            drawRoundedRect(ctx: ctx, rect: flowBox, radius: 10, fillColor: CGColor(red: 0.10, green: 0.14, blue: 0.22, alpha: 1.0), strokeColor: nil)
            drawText(ctx: ctx, text: "HOW IT IS SOLVED:", point: CGPoint(x: flowBox.origin.x + 16, y: flowBox.origin.y + 82), font: NSFont.boldSystemFont(ofSize: 14), color: NSColor(red: 0.4, green: 0.8, blue: 1.0, alpha: 1.0))
            drawText(ctx: ctx, text: "Tool declares pre-authored HTML template (ui://...) in metadata.", point: CGPoint(x: flowBox.origin.x + 16, y: flowBox.origin.y + 56), font: NSFont.systemFont(ofSize: 14), color: NSColor.white)
            drawText(ctx: ctx, text: "Harness mounts template in sandboxed <iframe> with CSP; JSON-RPC over postMessage.", point: CGPoint(x: flowBox.origin.x + 16, y: flowBox.origin.y + 30), font: NSFont.systemFont(ofSize: 14), color: NSColor(white: 0.85, alpha: 1.0))
            
            let mcpIssues = [
                ("✖ Web-Centric Runtime", "Relies on browser iframes or mobile WebViews; adds memory overhead & feels visually disconnected."),
                ("✖ Host Fragmentation", "Not every AI client supports UI extensions yet; servers must maintain plain-text fallbacks."),
                ("✖ Strict CSP & Sandbox Friction", "Scripts, fonts, localStorage and network locked down; widgets break unless bundled carefully.")
            ]
            for (idx, (title, desc)) in mcpIssues.enumerated() {
                let iy = innerRect.origin.y + 265 - CGFloat(idx * 80)
                let iBox = CGRect(x: innerRect.origin.x + 24, y: iy, width: innerRect.width - 48, height: 68)
                drawRoundedRect(ctx: ctx, rect: iBox, radius: 8, fillColor: CGColor(red: 0.13, green: 0.08, blue: 0.10, alpha: 1.0), strokeColor: CGColor(red: 0.8, green: 0.3, blue: 0.3, alpha: 0.5), lineWidth: 1.0)
                drawText(ctx: ctx, text: title, point: CGPoint(x: iBox.origin.x + 14, y: iBox.origin.y + 42), font: NSFont.boldSystemFont(ofSize: 15), color: NSColor(red: 1.0, green: 0.45, blue: 0.45, alpha: 1.0))
                drawText(ctx: ctx, text: desc, point: CGPoint(x: iBox.origin.x + 14, y: iBox.origin.y + 18), font: NSFont.systemFont(ofSize: 13), color: NSColor.white)
            }

        case 1:
            drawRoundedRect(ctx: ctx, rect: CGRect(x: innerRect.origin.x, y: innerRect.origin.y + 80, width: innerRect.width, height: 460), radius: 14, fillColor: CGColor(red: 0.06, green: 0.08, blue: 0.14, alpha: 1.0), strokeColor: CGColor(red: 0.90, green: 0.55, blue: 0.20, alpha: 0.8), lineWidth: 1.5)
            drawText(ctx: ctx, text: "2. ON-THE-FLY CODE GENERATION (ARTIFACTS / REACT)", point: CGPoint(x: innerRect.origin.x + 24, y: innerRect.origin.y + 495), font: NSFont.boldSystemFont(ofSize: 18), color: NSColor(red: 1.0, green: 0.70, blue: 0.30, alpha: 1.0))
            
            let flowBox = CGRect(x: innerRect.origin.x + 24, y: innerRect.origin.y + 360, width: innerRect.width - 48, height: 110)
            drawRoundedRect(ctx: ctx, rect: flowBox, radius: 10, fillColor: CGColor(red: 0.14, green: 0.11, blue: 0.08, alpha: 1.0), strokeColor: nil)
            drawText(ctx: ctx, text: "HOW IT IS SOLVED:", point: CGPoint(x: flowBox.origin.x + 16, y: flowBox.origin.y + 82), font: NSFont.boldSystemFont(ofSize: 14), color: NSColor(red: 1.0, green: 0.75, blue: 0.4, alpha: 1.0))
            drawText(ctx: ctx, text: "LLM writes raw HTML, CSS, SVG, or React JSX directly into its response stream.", point: CGPoint(x: flowBox.origin.x + 16, y: flowBox.origin.y + 56), font: NSFont.systemFont(ofSize: 14), color: NSColor.white)
            drawText(ctx: ctx, text: "Host harness renders that generated code inside an isolated browser sandbox or side panel.", point: CGPoint(x: flowBox.origin.x + 16, y: flowBox.origin.y + 30), font: NSFont.systemFont(ofSize: 14), color: NSColor(white: 0.85, alpha: 1.0))
            
            let artIssues = [
                ("✖ Token & Latency Bloat", "Streaming full UI boilerplate on every turn burns tokens & delays time-to-first-render."),
                ("✖ Runtime Fragility", "Generated code frequently references missing packages, wrong API versions, or blocked storage."),
                ("✖ Security & Containment", "Prompt-steered JS requires strict iframe isolation, separate origins, and CSP sandboxing.")
            ]
            for (idx, (title, desc)) in artIssues.enumerated() {
                let iy = innerRect.origin.y + 265 - CGFloat(idx * 80)
                let iBox = CGRect(x: innerRect.origin.x + 24, y: iy, width: innerRect.width - 48, height: 68)
                drawRoundedRect(ctx: ctx, rect: iBox, radius: 8, fillColor: CGColor(red: 0.14, green: 0.08, blue: 0.08, alpha: 1.0), strokeColor: CGColor(red: 0.9, green: 0.4, blue: 0.2, alpha: 0.5), lineWidth: 1.0)
                drawText(ctx: ctx, text: title, point: CGPoint(x: iBox.origin.x + 14, y: iBox.origin.y + 42), font: NSFont.boldSystemFont(ofSize: 15), color: NSColor(red: 1.0, green: 0.55, blue: 0.35, alpha: 1.0))
                drawText(ctx: ctx, text: desc, point: CGPoint(x: iBox.origin.x + 14, y: iBox.origin.y + 18), font: NSFont.systemFont(ofSize: 13), color: NSColor.white)
            }

        case 2:
            drawRoundedRect(ctx: ctx, rect: CGRect(x: innerRect.origin.x, y: innerRect.origin.y + 80, width: innerRect.width, height: 460), radius: 14, fillColor: CGColor(red: 0.06, green: 0.08, blue: 0.14, alpha: 1.0), strokeColor: CGColor(red: 0.55, green: 0.40, blue: 0.90, alpha: 0.8), lineWidth: 1.5)
            drawText(ctx: ctx, text: "3. DECLARATIVE JSON COMPONENT TREES (A2UI, ADAPTIVE CARDS)", point: CGPoint(x: innerRect.origin.x + 24, y: innerRect.origin.y + 495), font: NSFont.boldSystemFont(ofSize: 18), color: NSColor(red: 0.75, green: 0.60, blue: 1.0, alpha: 1.0))
            
            let flowBox = CGRect(x: innerRect.origin.x + 24, y: innerRect.origin.y + 360, width: innerRect.width - 48, height: 110)
            drawRoundedRect(ctx: ctx, rect: flowBox, radius: 10, fillColor: CGColor(red: 0.12, green: 0.10, blue: 0.18, alpha: 1.0), strokeColor: nil)
            drawText(ctx: ctx, text: "HOW IT IS SOLVED:", point: CGPoint(x: flowBox.origin.x + 16, y: flowBox.origin.y + 82), font: NSFont.boldSystemFont(ofSize: 14), color: NSColor(red: 0.8, green: 0.65, blue: 1.0, alpha: 1.0))
            drawText(ctx: ctx, text: "Agent emits declarative JSON payload describing components from client-registered catalog.", point: CGPoint(x: flowBox.origin.x + 16, y: flowBox.origin.y + 56), font: NSFont.systemFont(ofSize: 14), color: NSColor.white)
            drawText(ctx: ctx, text: "Native UI layers (SwiftUI, Compose, Flutter, React) map each JSON node to native widgets.", point: CGPoint(x: flowBox.origin.x + 16, y: flowBox.origin.y + 30), font: NSFont.systemFont(ofSize: 14), color: NSColor(white: 0.85, alpha: 1.0))
            
            let jsonIssues = [
                ("✖ Catalog Ceiling", "AI can only compose UI from primitives already registered; novel visualizations cannot be expressed."),
                ("✖ Verbose & Rigid Schemas", "Deeply nested JSON trees are bulky to stream; strict versioning required to avoid mobile breakage."),
                ("✖ High Client Maintenance", "Every supported OS (iOS, Android, Web) must implement and maintain custom matching renderers.")
            ]
            for (idx, (title, desc)) in jsonIssues.enumerated() {
                let iy = innerRect.origin.y + 265 - CGFloat(idx * 80)
                let iBox = CGRect(x: innerRect.origin.x + 24, y: iy, width: innerRect.width - 48, height: 68)
                drawRoundedRect(ctx: ctx, rect: iBox, radius: 8, fillColor: CGColor(red: 0.12, green: 0.08, blue: 0.14, alpha: 1.0), strokeColor: CGColor(red: 0.7, green: 0.4, blue: 0.9, alpha: 0.5), lineWidth: 1.0)
                drawText(ctx: ctx, text: title, point: CGPoint(x: iBox.origin.x + 14, y: iBox.origin.y + 42), font: NSFont.boldSystemFont(ofSize: 15), color: NSColor(red: 0.85, green: 0.65, blue: 1.0, alpha: 1.0))
                drawText(ctx: ctx, text: desc, point: CGPoint(x: iBox.origin.x + 14, y: iBox.origin.y + 18), font: NSFont.systemFont(ofSize: 13), color: NSColor.white)
            }

        default:
            drawRoundedRect(ctx: ctx, rect: CGRect(x: innerRect.origin.x, y: innerRect.origin.y + 80, width: innerRect.width, height: 460), radius: 14, fillColor: CGColor(red: 0.06, green: 0.08, blue: 0.14, alpha: 1.0), strokeColor: CGColor(red: 0.30, green: 0.75, blue: 0.60, alpha: 0.8), lineWidth: 1.5)
            drawText(ctx: ctx, text: "4. FIXED HOST-OWNED WIDGETS (\"CONTROLLED UI\")", point: CGPoint(x: innerRect.origin.x + 24, y: innerRect.origin.y + 495), font: NSFont.boldSystemFont(ofSize: 18), color: NSColor(red: 0.40, green: 0.90, blue: 0.75, alpha: 1.0))
            
            let flowBox = CGRect(x: innerRect.origin.x + 24, y: innerRect.origin.y + 360, width: innerRect.width - 48, height: 110)
            drawRoundedRect(ctx: ctx, rect: flowBox, radius: 10, fillColor: CGColor(red: 0.08, green: 0.14, blue: 0.12, alpha: 1.0), strokeColor: nil)
            drawText(ctx: ctx, text: "HOW IT IS SOLVED:", point: CGPoint(x: flowBox.origin.x + 16, y: flowBox.origin.y + 82), font: NSFont.boldSystemFont(ofSize: 14), color: NSColor(red: 0.4, green: 0.9, blue: 0.75, alpha: 1.0))
            drawText(ctx: ctx, text: "Host application pre-builds hardcoded components (calendar picker, confirmation card, checkout).", point: CGPoint(x: flowBox.origin.x + 16, y: flowBox.origin.y + 56), font: NSFont.systemFont(ofSize: 14), color: NSColor.white)
            drawText(ctx: ctx, text: "LLM simply calls a tool with structured JSON arguments to display and populate that component inline.", point: CGPoint(x: flowBox.origin.x + 16, y: flowBox.origin.y + 30), font: NSFont.systemFont(ofSize: 14), color: NSColor(white: 0.85, alpha: 1.0))
            
            let ctrlIssues = [
                ("✖ Locked Layout Flexibility", "AI cannot adapt layout, combine elements dynamically, or handle workflows outside pre-built paths."),
                ("✖ Slow Engineering Iteration", "Adding or changing a single UI element requires updating, testing, and shipping host application code.")
            ]
            for (idx, (title, desc)) in ctrlIssues.enumerated() {
                let iy = innerRect.origin.y + 245 - CGFloat(idx * 100)
                let iBox = CGRect(x: innerRect.origin.x + 24, y: iy, width: innerRect.width - 48, height: 85)
                drawRoundedRect(ctx: ctx, rect: iBox, radius: 8, fillColor: CGColor(red: 0.10, green: 0.14, blue: 0.12, alpha: 1.0), strokeColor: CGColor(red: 0.3, green: 0.8, blue: 0.6, alpha: 0.5), lineWidth: 1.0)
                drawText(ctx: ctx, text: title, point: CGPoint(x: iBox.origin.x + 16, y: iBox.origin.y + 54), font: NSFont.boldSystemFont(ofSize: 16), color: NSColor(red: 0.45, green: 0.95, blue: 0.75, alpha: 1.0))
                drawText(ctx: ctx, text: desc, point: CGPoint(x: iBox.origin.x + 16, y: iBox.origin.y + 24), font: NSFont.systemFont(ofSize: 14), color: NSColor.white)
            }
            
            let bottomBanner = CGRect(x: innerRect.origin.x + 24, y: innerRect.origin.y + 110, width: innerRect.width - 48, height: 50)
            drawRoundedRect(ctx: ctx, rect: bottomBanner, radius: 8, fillColor: CGColor(red: 0.12, green: 0.18, blue: 0.28, alpha: 0.9), strokeColor: CGColor(red: 0.3, green: 0.6, blue: 0.9, alpha: 0.7))
            drawText(ctx: ctx, text: "Industry Reality: Today's choices force trade-offs between heavy webviews, rigid catalogs, or locked layouts.", point: CGPoint(x: bottomBanner.origin.x + 20, y: bottomBanner.origin.y + 16), font: NSFont.boldSystemFont(ofSize: 14), color: NSColor.white)
        }
        
    case 2: // ACT 3: PROBLEM STATEMENT - NEED UNIVERSAL PROTOCOL WITH ZERO OVERHEADS
        switch activePtIdx {
        case 0: // Universal Protocol
            drawRoundedRect(ctx: ctx, rect: CGRect(x: innerRect.origin.x, y: innerRect.origin.y + 80, width: innerRect.width, height: 460), radius: 14, fillColor: CGColor(red: 0.05, green: 0.08, blue: 0.14, alpha: 1.0), strokeColor: CGColor(red: 0.2, green: 0.6, blue: 0.9, alpha: 0.8), lineWidth: 1.5)
            drawText(ctx: ctx, text: "REQUIREMENT 1: A UNIVERSAL OPEN PROTOCOL", point: CGPoint(x: innerRect.origin.x + 24, y: innerRect.origin.y + 495), font: NSFont.boldSystemFont(ofSize: 18), color: NSColor(red: 0.35, green: 0.8, blue: 1.0, alpha: 1.0))
            
            let uniPoints = [
                ("🌐 Single Standard Across All AI Clients", "Works across IDE extensions, web chat harnesses, CLI tools, and agent workflows."),
                ("🧩 Eliminate Host Fragmentation", "Servers and tools maintain ONE declarative output format instead of custom client templates."),
                ("🔓 Independent of Proprietary Runtimes", "Free from vendor lock-in; open, formal, context-free grammar specification."),
                ("⚡ Direct Ingestion", "Immediate host parsing without bulky translation layers or middleware.")
            ]
            for (uIdx, (utitle, udesc)) in uniPoints.enumerated() {
                let uy = innerRect.origin.y + 360 - CGFloat(uIdx * 90)
                let uBox = CGRect(x: innerRect.origin.x + 24, y: uy, width: innerRect.width - 48, height: 75)
                drawRoundedRect(ctx: ctx, rect: uBox, radius: 10, fillColor: CGColor(red: 0.08, green: 0.12, blue: 0.20, alpha: 1.0), strokeColor: nil)
                drawText(ctx: ctx, text: utitle, point: CGPoint(x: uBox.origin.x + 16, y: uBox.origin.y + 46), font: NSFont.boldSystemFont(ofSize: 16), color: NSColor(red: 0.4, green: 0.85, blue: 1.0, alpha: 1.0))
                drawText(ctx: ctx, text: udesc, point: CGPoint(x: uBox.origin.x + 16, y: uBox.origin.y + 20), font: NSFont.systemFont(ofSize: 13, weight: .regular), color: NSColor.white)
            }
            drawText(ctx: ctx, text: "The industry needs a shared universal UI standard, not isolated company silos.", point: CGPoint(x: innerRect.origin.x + 24, y: innerRect.origin.y + 95), font: NSFont.boldSystemFont(ofSize: 16), color: NSColor(red: 0.4, green: 0.9, blue: 0.6, alpha: 1.0))
            
        case 1: // Minimal Token Footprint
            drawRoundedRect(ctx: ctx, rect: CGRect(x: innerRect.origin.x, y: innerRect.origin.y + 80, width: innerRect.width, height: 460), radius: 14, fillColor: CGColor(red: 0.05, green: 0.08, blue: 0.14, alpha: 1.0), strokeColor: CGColor(red: 0.2, green: 0.8, blue: 0.5, alpha: 0.8), lineWidth: 1.5)
            drawText(ctx: ctx, text: "REQUIREMENT 2: MINIMAL TOKEN FOOTPRINT & VELOCITY", point: CGPoint(x: innerRect.origin.x + 24, y: innerRect.origin.y + 495), font: NSFont.boldSystemFont(ofSize: 18), color: NSColor(red: 0.35, green: 0.9, blue: 0.6, alpha: 1.0))
            
            let barData = [
                ("Full React / HTML Component", 650, NSColor(red: 0.9, green: 0.3, blue: 0.3, alpha: 1.0), "High token footprint (boilerplate, styles, bundler hooks)"),
                ("Nested JSON Component Tree", 280, NSColor(red: 0.9, green: 0.6, blue: 0.2, alpha: 1.0), "Bulky schema structure (verbose, rigid catalog)"),
                ("The Universal Protocol Target", 45, NSColor(red: 0.2, green: 0.8, blue: 0.5, alpha: 1.0), "Compact declarative syntax (streams at plain text velocity)")
            ]
            for (bIdx, (label, tokens, col, note)) in barData.enumerated() {
                let by = innerRect.origin.y + 340 - CGFloat(bIdx * 110)
                drawText(ctx: ctx, text: label, point: CGPoint(x: innerRect.origin.x + 24, y: by + 50), font: NSFont.boldSystemFont(ofSize: 16), color: NSColor.white)
                let maxW = innerRect.width - 240
                let w = CGFloat(tokens) / 700.0 * maxW
                let barR = CGRect(x: innerRect.origin.x + 24, y: by + 15, width: max(w, 40), height: 28)
                drawRoundedRect(ctx: ctx, rect: barR, radius: 6, fillColor: col.cgColor, strokeColor: nil)
                drawText(ctx: ctx, text: "\(tokens) TOKENS", point: CGPoint(x: barR.origin.x + barR.width + 15, y: by + 22), font: NSFont.boldSystemFont(ofSize: 14), color: col)
                drawText(ctx: ctx, text: note, point: CGPoint(x: innerRect.origin.x + 24, y: by - 10), font: NSFont.systemFont(ofSize: 13), color: NSColor(white: 0.7, alpha: 1.0))
            }
            drawText(ctx: ctx, text: "A universal declarative protocol must stream at the velocity and cost of plain Markdown.", point: CGPoint(x: innerRect.origin.x + 24, y: innerRect.origin.y + 95), font: NSFont.boldSystemFont(ofSize: 16), color: NSColor(red: 0.4, green: 0.9, blue: 0.6, alpha: 1.0))
            
        case 2: // Secure Declarative Isolation
            drawRoundedRect(ctx: ctx, rect: CGRect(x: innerRect.origin.x, y: innerRect.origin.y + 80, width: innerRect.width, height: 460), radius: 14, fillColor: CGColor(red: 0.05, green: 0.12, blue: 0.08, alpha: 1.0), strokeColor: CGColor(red: 0.2, green: 0.8, blue: 0.5, alpha: 0.8), lineWidth: 1.5)
            drawText(ctx: ctx, text: "REQUIREMENT 3: SECURE DECLARATIVE ISOLATION", point: CGPoint(x: innerRect.origin.x + 24, y: innerRect.origin.y + 495), font: NSFont.boldSystemFont(ofSize: 18), color: NSColor(red: 0.3, green: 0.9, blue: 0.6, alpha: 1.0))
            
            let secPoints = [
                ("🛡 Script-Free Markup", "Pure declarative markup nodes: no executable JavaScript, no DOM scripts, no eval."),
                ("🔒 Seamless Host Embedding", "Runs safely in-process without heavy iframe boundaries or separate origins."),
                ("📐 Strictly Typed AST", "Every node validates against formal schema rules before rendering, eliminating unexpected UI states."),
                ("⚡ Instant First-Frame Render", "Renders immediately as tokens stream without bundling, transpilation or hydration.")
            ]
            for (sIdx, (stitle, sdesc)) in secPoints.enumerated() {
                let sy = innerRect.origin.y + 360 - CGFloat(sIdx * 90)
                let sBox = CGRect(x: innerRect.origin.x + 24, y: sy, width: innerRect.width - 48, height: 75)
                drawRoundedRect(ctx: ctx, rect: sBox, radius: 10, fillColor: CGColor(red: 0.08, green: 0.16, blue: 0.12, alpha: 1.0), strokeColor: nil)
                drawText(ctx: ctx, text: stitle, point: CGPoint(x: sBox.origin.x + 16, y: sBox.origin.y + 46), font: NSFont.boldSystemFont(ofSize: 16), color: NSColor(red: 0.4, green: 0.9, blue: 0.6, alpha: 1.0))
                drawText(ctx: ctx, text: sdesc, point: CGPoint(x: sBox.origin.x + 16, y: sBox.origin.y + 20), font: NSFont.systemFont(ofSize: 13, weight: .regular), color: NSColor.white)
            }
            drawText(ctx: ctx, text: "Enterprise Trust: Safe to render directly on workstations and mobile without sandboxing friction.", point: CGPoint(x: innerRect.origin.x + 24, y: innerRect.origin.y + 95), font: NSFont.boldSystemFont(ofSize: 16), color: NSColor(red: 0.4, green: 0.9, blue: 0.6, alpha: 1.0))
            
        default: // Closed Feedback Loop
            drawRoundedRect(ctx: ctx, rect: CGRect(x: innerRect.origin.x, y: innerRect.origin.y + 80, width: innerRect.width, height: 460), radius: 14, fillColor: CGColor(red: 0.06, green: 0.08, blue: 0.15, alpha: 1.0), strokeColor: CGColor(red: 0.4, green: 0.7, blue: 1.0, alpha: 0.8), lineWidth: 1.5)
            drawText(ctx: ctx, text: "REQUIREMENT 4: CLOSED BIDIRECTIONAL FEEDBACK LOOP", point: CGPoint(x: innerRect.origin.x + 24, y: innerRect.origin.y + 495), font: NSFont.boldSystemFont(ofSize: 18), color: NSColor(red: 0.4, green: 0.8, blue: 1.0, alpha: 1.0))
            
            let steps = [
                ("1. AI Emits Declarative UI", "Streams rich interactive structure directly in turn context", NSColor(red: 0.3, green: 0.7, blue: 1.0, alpha: 1.0)),
                ("2. User Interacts", "Taps button, adjusts slider, selects pills in native widgets", NSColor(red: 0.3, green: 0.9, blue: 0.5, alpha: 1.0)),
                ("3. Typed Action Payload", "Client packages structured state payload back to host", NSColor(red: 1.0, green: 0.8, blue: 0.3, alpha: 1.0)),
                ("4. AI Resumes Plan", "Model receives exact parameters with mathematical certainty", NSColor(red: 0.9, green: 0.5, blue: 1.0, alpha: 1.0))
            ]
            for (idx, (stitle, sdesc, scol)) in steps.enumerated() {
                let sy = innerRect.origin.y + 360 - CGFloat(idx * 90)
                let sBox = CGRect(x: innerRect.origin.x + 24, y: sy, width: innerRect.width - 48, height: 75)
                drawRoundedRect(ctx: ctx, rect: sBox, radius: 10, fillColor: CGColor(red: 0.10, green: 0.13, blue: 0.22, alpha: 1.0), strokeColor: scol.cgColor, lineWidth: 1.5)
                drawText(ctx: ctx, text: stitle, point: CGPoint(x: sBox.origin.x + 16, y: sBox.origin.y + 46), font: NSFont.boldSystemFont(ofSize: 16), color: scol)
                drawText(ctx: ctx, text: sdesc, point: CGPoint(x: sBox.origin.x + 16, y: sBox.origin.y + 20), font: NSFont.systemFont(ofSize: 14), color: NSColor.white)
            }
            drawText(ctx: ctx, text: "The feedback loop must be closed: User taps deliver typed state back to AI memory.", point: CGPoint(x: innerRect.origin.x + 24, y: innerRect.origin.y + 95), font: NSFont.boldSystemFont(ofSize: 16), color: NSColor(red: 0.4, green: 0.9, blue: 0.6, alpha: 1.0))
        }
        
    case 3: // ACT 4: The A-MDUI Solution & Syntax
        switch activePtIdx {
        case 0:
            drawRoundedRect(ctx: ctx, rect: CGRect(x: innerRect.origin.x, y: innerRect.origin.y + 80, width: innerRect.width, height: 460), radius: 14, fillColor: CGColor(red: 0.05, green: 0.07, blue: 0.12, alpha: 1.0), strokeColor: CGColor(red: 0.2, green: 0.6, blue: 0.95, alpha: 0.8), lineWidth: 1.5)
            drawText(ctx: ctx, text: "THE 4 CORE 3-CHARACTER SIGILS", point: CGPoint(x: innerRect.origin.x + 24, y: innerRect.origin.y + 495), font: NSFont.boldSystemFont(ofSize: 18), color: NSColor(red: 0.35, green: 0.85, blue: 1.0, alpha: 1.0))
            
            let sigils = [
                (":::", "CONTAINERS", "Cards, Rows, Columns, Grids, Stepper Wizards", NSColor(red: 0.2, green: 0.8, blue: 1.0, alpha: 1.0)),
                ("???", "INPUTS", "Text, Number, Segmented Pills, Sliders, Dropdowns", NSColor(red: 0.2, green: 0.9, blue: 0.5, alpha: 1.0)),
                ("|||", "CONDITIONALS", "Reactive branching: show/hide widgets based on state", NSColor(red: 1.0, green: 0.7, blue: 0.2, alpha: 1.0)),
                ("!!!", "ACTIONS", "Primary, Secondary, and Destructive interactive buttons", NSColor(red: 1.0, green: 0.4, blue: 0.5, alpha: 1.0))
            ]
            for (sIdx, (sig, name, desc, col)) in sigils.enumerated() {
                let sy = innerRect.origin.y + 360 - CGFloat(sIdx * 90)
                let sBox = CGRect(x: innerRect.origin.x + 24, y: sy, width: innerRect.width - 48, height: 75)
                drawRoundedRect(ctx: ctx, rect: sBox, radius: 10, fillColor: CGColor(red: 0.09, green: 0.12, blue: 0.19, alpha: 1.0), strokeColor: col.cgColor, lineWidth: 1.5)
                
                let sigPill = CGRect(x: sBox.origin.x + 16, y: sBox.origin.y + 18, width: 60, height: 40)
                drawRoundedRect(ctx: ctx, rect: sigPill, radius: 8, fillColor: col.cgColor, strokeColor: nil)
                drawText(ctx: ctx, text: sig, point: CGPoint(x: sigPill.origin.x + 12, y: sigPill.origin.y + 11), font: NSFont.monospacedSystemFont(ofSize: 18, weight: .heavy), color: NSColor.black)
                
                drawText(ctx: ctx, text: name, point: CGPoint(x: sBox.origin.x + 95, y: sBox.origin.y + 44), font: NSFont.boldSystemFont(ofSize: 16), color: col)
                drawText(ctx: ctx, text: desc, point: CGPoint(x: sBox.origin.x + 95, y: sBox.origin.y + 20), font: NSFont.systemFont(ofSize: 14), color: NSColor.white)
            }
            drawText(ctx: ctx, text: "Line-anchored, symmetric, easy for LLMs to generate without error.", point: CGPoint(x: innerRect.origin.x + 24, y: innerRect.origin.y + 95), font: NSFont.boldSystemFont(ofSize: 16), color: NSColor(red: 0.4, green: 0.9, blue: 0.6, alpha: 1.0))
            
        case 1: // Statement 2: Ultra-Compact Syntax vs Living Reactive Component
            drawRoundedRect(ctx: ctx, rect: CGRect(x: innerRect.origin.x, y: innerRect.origin.y + 80, width: innerRect.width, height: 460), radius: 14, fillColor: CGColor(red: 0.05, green: 0.07, blue: 0.12, alpha: 1.0), strokeColor: CGColor(red: 0.2, green: 0.7, blue: 0.9, alpha: 0.8), lineWidth: 1.5)
            drawText(ctx: ctx, text: "45-TOKEN SYNTAX TO LIVING REACTIVE COMPONENT", point: CGPoint(x: innerRect.origin.x + 24, y: innerRect.origin.y + 495), font: NSFont.boldSystemFont(ofSize: 18), color: NSColor(red: 0.4, green: 0.85, blue: 1.0, alpha: 1.0))
            
            // Left half: raw syntax
            let leftHalf = CGRect(x: innerRect.origin.x + 20, y: innerRect.origin.y + 110, width: (innerRect.width - 50) / 2, height: 360)
            drawRoundedRect(ctx: ctx, rect: leftHalf, radius: 10, fillColor: CGColor(red: 0.02, green: 0.03, blue: 0.06, alpha: 1.0), strokeColor: CGColor(red: 0.2, green: 0.4, blue: 0.6, alpha: 0.8))
            drawText(ctx: ctx, text: "RAW .mdui CODE (45 TOKENS)", point: CGPoint(x: leftHalf.origin.x + 16, y: leftHalf.origin.y + 325), font: NSFont.boldSystemFont(ofSize: 14), color: NSColor(red: 0.4, green: 0.8, blue: 1.0, alpha: 1.0))
            let mduiSnippet = """
            ::: card
            ### Consultation Request
            ??? doctor "Specialty" segmented
                options:["General", "Dentist*"]
            ||| @doctor == "Dentist"
            ??? procedure "Procedure"
                options:["Cleaning*", "Exam"]
            |||
            [Book Appointment →](action:submit){primary}
            :::
            """
            drawWrappedText(ctx: ctx, text: mduiSnippet, rect: CGRect(x: leftHalf.origin.x + 16, y: leftHalf.origin.y + 40, width: leftHalf.width - 32, height: 280), font: NSFont.monospacedSystemFont(ofSize: 13, weight: .regular), color: NSColor(red: 0.5, green: 0.85, blue: 0.95, alpha: 1.0))
            
            // Right half: rendered visual card
            let rightHalf = CGRect(x: innerRect.origin.x + 30 + (innerRect.width - 50) / 2, y: innerRect.origin.y + 110, width: (innerRect.width - 50) / 2, height: 360)
            drawRoundedRect(ctx: ctx, rect: rightHalf, radius: 10, fillColor: CGColor(red: 0.09, green: 0.12, blue: 0.18, alpha: 1.0), strokeColor: CGColor(red: 0.2, green: 0.7, blue: 0.4, alpha: 0.8))
            drawText(ctx: ctx, text: "INSTANT NATIVE COMPONENT", point: CGPoint(x: rightHalf.origin.x + 16, y: rightHalf.origin.y + 325), font: NSFont.boldSystemFont(ofSize: 14), color: NSColor(red: 0.4, green: 0.9, blue: 0.6, alpha: 1.0))
            
            // Real High-Fidelity Native Card Layout with Questions
            let miniCard = CGRect(x: rightHalf.origin.x + 14, y: rightHalf.origin.y + 20, width: rightHalf.width - 28, height: 300)
            drawRoundedRect(ctx: ctx, rect: miniCard, radius: 12, fillColor: CGColor(red: 0.08, green: 0.11, blue: 0.17, alpha: 1.0), strokeColor: CGColor(red: 0.18, green: 0.25, blue: 0.38, alpha: 0.9), lineWidth: 1.5)
            
            // Card Header
            drawText(ctx: ctx, text: "Consultation Request", point: CGPoint(x: miniCard.origin.x + 14, y: miniCard.origin.y + 268), font: NSFont.boldSystemFont(ofSize: 15), color: NSColor.white)
            let badgeTag = CGRect(x: miniCard.origin.x + miniCard.width - 134, y: miniCard.origin.y + 266, width: 120, height: 22)
            drawRoundedRect(ctx: ctx, rect: badgeTag, radius: 6, fillColor: CGColor(red: 0.05, green: 0.22, blue: 0.15, alpha: 1.0), strokeColor: CGColor(red: 0.15, green: 0.65, blue: 0.40, alpha: 0.8), lineWidth: 1.0)
            drawText(ctx: ctx, text: "● Native Control", point: CGPoint(x: badgeTag.origin.x + 10, y: badgeTag.origin.y + 5), font: NSFont.boldSystemFont(ofSize: 11), color: NSColor(red: 0.3, green: 0.9, blue: 0.6, alpha: 1.0))
            
            // Question 1: Segmented Control
            drawText(ctx: ctx, text: "SPECIALTY (??? doctor segmented)", point: CGPoint(x: miniCard.origin.x + 14, y: miniCard.origin.y + 240), font: NSFont.boldSystemFont(ofSize: 11), color: NSColor(red: 0.5, green: 0.7, blue: 0.9, alpha: 1.0))
            let segTrack = CGRect(x: miniCard.origin.x + 14, y: miniCard.origin.y + 198, width: miniCard.width - 28, height: 34)
            drawRoundedRect(ctx: ctx, rect: segTrack, radius: 8, fillColor: CGColor(red: 0.04, green: 0.06, blue: 0.10, alpha: 1.0), strokeColor: CGColor(red: 0.15, green: 0.20, blue: 0.30, alpha: 0.8))
            let segW = segTrack.width / 3.0
            
            let s1 = CGRect(x: segTrack.origin.x + 2, y: segTrack.origin.y + 2, width: segW - 4, height: segTrack.height - 4)
            drawRoundedRect(ctx: ctx, rect: s1, radius: 6, fillColor: CGColor(red: 0.08, green: 0.11, blue: 0.17, alpha: 1.0), strokeColor: nil)
            drawText(ctx: ctx, text: "General", point: CGPoint(x: s1.origin.x + 24, y: s1.origin.y + 8), font: NSFont.systemFont(ofSize: 13, weight: .medium), color: NSColor(white: 0.7, alpha: 1.0))
            
            let s2 = CGRect(x: segTrack.origin.x + segW + 2, y: segTrack.origin.y + 2, width: segW - 4, height: segTrack.height - 4)
            drawRoundedRect(ctx: ctx, rect: s2, radius: 6, fillColor: CGColor(red: 0.15, green: 0.45, blue: 0.90, alpha: 1.0), strokeColor: CGColor(red: 0.4, green: 0.7, blue: 1.0, alpha: 0.9), lineWidth: 1.0)
            drawText(ctx: ctx, text: "✓ Dentist", point: CGPoint(x: s2.origin.x + 22, y: s2.origin.y + 8), font: NSFont.boldSystemFont(ofSize: 13), color: NSColor.white)
            
            let s3 = CGRect(x: segTrack.origin.x + (segW * 2) + 2, y: segTrack.origin.y + 2, width: segW - 4, height: segTrack.height - 4)
            drawRoundedRect(ctx: ctx, rect: s3, radius: 6, fillColor: CGColor(red: 0.08, green: 0.11, blue: 0.17, alpha: 1.0), strokeColor: nil)
            drawText(ctx: ctx, text: "Eye Care", point: CGPoint(x: s3.origin.x + 22, y: s3.origin.y + 8), font: NSFont.systemFont(ofSize: 13, weight: .medium), color: NSColor(white: 0.7, alpha: 1.0))
            
            // Question 2: Dynamic Conditional Branch (shown because Dentist is selected!)
            drawText(ctx: ctx, text: "PROCEDURE (||| @doctor == 'Dentist')", point: CGPoint(x: miniCard.origin.x + 14, y: miniCard.origin.y + 168), font: NSFont.boldSystemFont(ofSize: 11), color: NSColor(red: 1.0, green: 0.75, blue: 0.25, alpha: 1.0))
            let dropBox = CGRect(x: miniCard.origin.x + 14, y: miniCard.origin.y + 124, width: miniCard.width - 28, height: 36)
            drawRoundedRect(ctx: ctx, rect: dropBox, radius: 8, fillColor: CGColor(red: 0.04, green: 0.06, blue: 0.10, alpha: 1.0), strokeColor: CGColor(red: 0.85, green: 0.60, blue: 0.15, alpha: 0.8), lineWidth: 1.0)
            drawText(ctx: ctx, text: "🦷 Dental Cleaning (Selected)", point: CGPoint(x: dropBox.origin.x + 12, y: dropBox.origin.y + 10), font: NSFont.systemFont(ofSize: 13, weight: .medium), color: NSColor.white)
            drawText(ctx: ctx, text: "▼", point: CGPoint(x: dropBox.origin.x + dropBox.width - 24, y: dropBox.origin.y + 10), font: NSFont.systemFont(ofSize: 12), color: NSColor(white: 0.6, alpha: 1.0))
            
            // Action Button
            let mBtn = CGRect(x: miniCard.origin.x + 14, y: miniCard.origin.y + 60, width: miniCard.width - 28, height: 46)
            drawRoundedRect(ctx: ctx, rect: mBtn, radius: 10, fillColor: CGColor(red: 0.14, green: 0.45, blue: 0.92, alpha: 1.0), strokeColor: CGColor(red: 0.35, green: 0.70, blue: 1.0, alpha: 0.9), lineWidth: 1.5)
            drawText(ctx: ctx, text: "Book Appointment →", point: CGPoint(x: mBtn.origin.x + 85, y: mBtn.origin.y + 15), font: NSFont.boldSystemFont(ofSize: 15), color: NSColor.white)
            
            // Sub-caption
            drawText(ctx: ctx, text: "✓ Reactive conditional branch (||| @doctor == 'Dentist') rendered in native state.", point: CGPoint(x: miniCard.origin.x + 14, y: miniCard.origin.y + 24), font: NSFont.systemFont(ofSize: 10, weight: .medium), color: NSColor(red: 0.3, green: 0.85, blue: 0.55, alpha: 1.0))
            
        case 2:
            drawRoundedRect(ctx: ctx, rect: CGRect(x: innerRect.origin.x, y: innerRect.origin.y + 80, width: innerRect.width, height: 460), radius: 14, fillColor: CGColor(red: 0.05, green: 0.08, blue: 0.15, alpha: 1.0), strokeColor: CGColor(red: 0.4, green: 0.6, blue: 0.9, alpha: 0.8), lineWidth: 1.5)
            drawText(ctx: ctx, text: "THE 2-LAYER COMPILATION PIPELINE", point: CGPoint(x: innerRect.origin.x + 24, y: innerRect.origin.y + 495), font: NSFont.boldSystemFont(ofSize: 18), color: NSColor(red: 0.4, green: 0.8, blue: 1.0, alpha: 1.0))
            
            let pipelineBoxes = [
                ("LAYER 1: BLOCK AST", "Decoupled parse-time tree. Streams line-by-line without waiting for EOF.", NSColor(red: 0.3, green: 0.7, blue: 1.0, alpha: 1.0)),
                ("STATE HYDRATION BRIDGE", "Binds live form values, computes reactive conditional visibility (|||).", NSColor(red: 1.0, green: 0.75, blue: 0.3, alpha: 1.0)),
                ("LAYER 2: RENDERNODE TREE", "Platform-specific semantic node tree ready for direct rendering.", NSColor(red: 0.3, green: 0.9, blue: 0.5, alpha: 1.0))
            ]
            for (pIdx, (ptitle, pdesc, pcol)) in pipelineBoxes.enumerated() {
                let py = innerRect.origin.y + 350 - CGFloat(pIdx * 110)
                let pBox = CGRect(x: innerRect.origin.x + 30, y: py, width: innerRect.width - 60, height: 85)
                drawRoundedRect(ctx: ctx, rect: pBox, radius: 10, fillColor: CGColor(red: 0.09, green: 0.12, blue: 0.20, alpha: 1.0), strokeColor: pcol.cgColor, lineWidth: 1.5)
                drawText(ctx: ctx, text: ptitle, point: CGPoint(x: pBox.origin.x + 20, y: pBox.origin.y + 50), font: NSFont.boldSystemFont(ofSize: 16), color: pcol)
                drawText(ctx: ctx, text: pdesc, point: CGPoint(x: pBox.origin.x + 20, y: pBox.origin.y + 20), font: NSFont.systemFont(ofSize: 14), color: NSColor.white)
            }
            drawText(ctx: ctx, text: "Separation of structure and platform rendering enables multi-target compilation.", point: CGPoint(x: innerRect.origin.x + 24, y: innerRect.origin.y + 95), font: NSFont.boldSystemFont(ofSize: 16), color: NSColor(red: 0.4, green: 0.9, blue: 0.6, alpha: 1.0))
            
        default:
            drawRoundedRect(ctx: ctx, rect: CGRect(x: innerRect.origin.x, y: innerRect.origin.y + 80, width: innerRect.width, height: 460), radius: 14, fillColor: CGColor(red: 0.05, green: 0.08, blue: 0.15, alpha: 1.0), strokeColor: CGColor(red: 0.3, green: 0.7, blue: 1.0, alpha: 0.8), lineWidth: 1.5)
            drawText(ctx: ctx, text: "ONE SPECIFICATION · THREE NATIVE TARGETS", point: CGPoint(x: innerRect.origin.x + 24, y: innerRect.origin.y + 495), font: NSFont.boldSystemFont(ofSize: 18), color: NSColor(red: 0.4, green: 0.85, blue: 1.0, alpha: 1.0))
            
            let platforms = [
                ("Apple iOS & macOS", "SwiftUI Native Framework", "Pure Native Controls · Dynamic Type · VoiceOver Support", NSColor(red: 0.2, green: 0.65, blue: 1.0, alpha: 1.0)),
                ("Google Android", "Jetpack Compose", "Material 3 · TalkBack Accessibility · 60/120 FPS", NSColor(red: 0.2, green: 0.85, blue: 0.55, alpha: 1.0)),
                ("Desktop / Web IDE", "Custom Elements (@a-mdui/web)", "Theme-Adaptive · Antigravity & VS Code", NSColor(red: 0.9, green: 0.6, blue: 0.25, alpha: 1.0))
            ]
            for (pfIdx, (pname, ptech, psub, pcol)) in platforms.enumerated() {
                let pfy = innerRect.origin.y + 350 - CGFloat(pfIdx * 110)
                let pfBox = CGRect(x: innerRect.origin.x + 24, y: pfy, width: innerRect.width - 48, height: 90)
                drawRoundedRect(ctx: ctx, rect: pfBox, radius: 10, fillColor: CGColor(red: 0.08, green: 0.11, blue: 0.18, alpha: 1.0), strokeColor: pcol.cgColor, lineWidth: 1.5)
                drawText(ctx: ctx, text: pname, point: CGPoint(x: pfBox.origin.x + 20, y: pfBox.origin.y + 55), font: NSFont.boldSystemFont(ofSize: 17), color: pcol)
                drawText(ctx: ctx, text: ptech, point: CGPoint(x: pfBox.origin.x + 20, y: pfBox.origin.y + 32), font: NSFont.boldSystemFont(ofSize: 14), color: NSColor.white)
                drawText(ctx: ctx, text: psub, point: CGPoint(x: pfBox.origin.x + 20, y: pfBox.origin.y + 12), font: NSFont.systemFont(ofSize: 12), color: NSColor(white: 0.7, alpha: 1.0))
            }
            drawText(ctx: ctx, text: "Write or stream once · Deliver true native UX on every device.", point: CGPoint(x: innerRect.origin.x + 24, y: innerRect.origin.y + 95), font: NSFont.boldSystemFont(ofSize: 16), color: NSColor(red: 0.4, green: 0.9, blue: 0.6, alpha: 1.0))
        }
        
    default: // ACT 5: Grammar Constraints & Closed Loop
        switch activePtIdx {
        case 0:
            drawRoundedRect(ctx: ctx, rect: CGRect(x: innerRect.origin.x, y: innerRect.origin.y + 80, width: innerRect.width, height: 460), radius: 14, fillColor: CGColor(red: 0.05, green: 0.12, blue: 0.08, alpha: 1.0), strokeColor: CGColor(red: 0.2, green: 0.8, blue: 0.5, alpha: 0.8), lineWidth: 1.5)
            drawText(ctx: ctx, text: "GRAMMAR-CONSTRAINED DECODING (GCD)", point: CGPoint(x: innerRect.origin.x + 24, y: innerRect.origin.y + 495), font: NSFont.boldSystemFont(ofSize: 18), color: NSColor(red: 0.3, green: 0.9, blue: 0.6, alpha: 1.0))
            
            let gcdSteps = """
            // Formal Logit Masking Pipeline:
            1. Model proposes next token probabilities.
            2. Grammar engine (CFG/EBNF) computes valid follow-tokens.
            3. Invalid tokens are masked with -infinity logits.
            4. Only mathematically valid A-MDUI tokens are sampled!
            
            RESULT: 0% SYNTAX ERROR RATE. 0% TOKEN HALLUCINATIONS.
            """
            drawWrappedText(ctx: ctx, text: gcdSteps, rect: CGRect(x: innerRect.origin.x + 36, y: innerRect.origin.y + 210, width: innerRect.width - 72, height: 260), font: NSFont.monospacedSystemFont(ofSize: 15, weight: .regular), color: NSColor(red: 0.4, green: 0.9, blue: 0.6, alpha: 1.0))
            
            let statBox = CGRect(x: innerRect.origin.x + 30, y: innerRect.origin.y + 110, width: innerRect.width - 60, height: 60)
            drawRoundedRect(ctx: ctx, rect: statBox, radius: 8, fillColor: CGColor(red: 0.08, green: 0.18, blue: 0.12, alpha: 1.0), strokeColor: CGColor(red: 0.3, green: 0.8, blue: 0.5, alpha: 0.8))
            drawText(ctx: ctx, text: "✓ Mathematical guarantee: Output is ALWAYS 100% parseable.", point: CGPoint(x: statBox.origin.x + 20, y: statBox.origin.y + 20), font: NSFont.boldSystemFont(ofSize: 16), color: NSColor.white)
            
        case 1:
            drawRoundedRect(ctx: ctx, rect: CGRect(x: innerRect.origin.x, y: innerRect.origin.y + 80, width: innerRect.width, height: 460), radius: 14, fillColor: CGColor(red: 0.05, green: 0.08, blue: 0.14, alpha: 1.0), strokeColor: CGColor(red: 0.4, green: 0.6, blue: 0.9, alpha: 0.8), lineWidth: 1.5)
            drawText(ctx: ctx, text: "OFFICIAL GRAMMAR IMPLEMENTATIONS", point: CGPoint(x: innerRect.origin.x + 24, y: innerRect.origin.y + 495), font: NSFont.boldSystemFont(ofSize: 18), color: NSColor(red: 0.4, green: 0.8, blue: 1.0, alpha: 1.0))
            
            let gBoxes = [
                ("XGrammar EBNF", "vLLM · SGLang · Hugging Face TGI", "High-throughput server-side constrained decoding at scale.", NSColor(red: 0.3, green: 0.7, blue: 1.0, alpha: 1.0)),
                ("llama.cpp GBNF", "llama.cpp · Ollama · Local Edge Run", "Local workstation constrained decoding without cloud dependencies or latency.", NSColor(red: 1.0, green: 0.75, blue: 0.3, alpha: 1.0))
            ]
            for (gIdx, (gtitle, gsub, gdesc, gcol)) in gBoxes.enumerated() {
                let gy = innerRect.origin.y + 310 - CGFloat(gIdx * 140)
                let gBox = CGRect(x: innerRect.origin.x + 30, y: gy, width: innerRect.width - 60, height: 115)
                drawRoundedRect(ctx: ctx, rect: gBox, radius: 10, fillColor: CGColor(red: 0.09, green: 0.12, blue: 0.20, alpha: 1.0), strokeColor: gcol.cgColor, lineWidth: 1.5)
                drawText(ctx: ctx, text: gtitle, point: CGPoint(x: gBox.origin.x + 20, y: gBox.origin.y + 75), font: NSFont.boldSystemFont(ofSize: 18), color: gcol)
                drawText(ctx: ctx, text: gsub, point: CGPoint(x: gBox.origin.x + 20, y: gBox.origin.y + 48), font: NSFont.boldSystemFont(ofSize: 14), color: NSColor.white)
                drawText(ctx: ctx, text: gdesc, point: CGPoint(x: gBox.origin.x + 20, y: gBox.origin.y + 20), font: NSFont.systemFont(ofSize: 13), color: NSColor(white: 0.75, alpha: 1.0))
            }
            drawText(ctx: ctx, text: "Supported in production clouds and local developer laptops.", point: CGPoint(x: innerRect.origin.x + 24, y: innerRect.origin.y + 95), font: NSFont.boldSystemFont(ofSize: 16), color: NSColor(red: 0.4, green: 0.9, blue: 0.6, alpha: 1.0))
            
        case 2:
            drawRoundedRect(ctx: ctx, rect: CGRect(x: innerRect.origin.x, y: innerRect.origin.y + 80, width: innerRect.width, height: 460), radius: 14, fillColor: CGColor(red: 0.06, green: 0.09, blue: 0.16, alpha: 1.0), strokeColor: CGColor(red: 0.3, green: 0.7, blue: 0.95, alpha: 0.8), lineWidth: 1.5)
            drawText(ctx: ctx, text: "TYPED [USER_UI_ACTION] EVENT RETURNED TO AGENT", point: CGPoint(x: innerRect.origin.x + 24, y: innerRect.origin.y + 495), font: NSFont.boldSystemFont(ofSize: 18), color: NSColor(red: 0.4, green: 0.85, blue: 1.0, alpha: 1.0))
            
            let jsonPayload = """
            [USER_UI_ACTION] {
              "action": "submit",
              "triggerId": "btn_book",
              "state": {
                "doctor": "Dentist",
                "time": "Morning",
                "date": "2026-11-24",
                "confirmed": true
              }
            }
            
            // AI Agent immediately resumes execution with exact typed data!
            """
            drawWrappedText(ctx: ctx, text: jsonPayload, rect: CGRect(x: innerRect.origin.x + 36, y: innerRect.origin.y + 175, width: innerRect.width - 72, height: 285), font: NSFont.monospacedSystemFont(ofSize: 15, weight: .regular), color: NSColor(red: 0.5, green: 0.9, blue: 0.6, alpha: 1.0))
            
            drawText(ctx: ctx, text: "Unambiguous structured schema. Pure deterministic state delivery.", point: CGPoint(x: innerRect.origin.x + 24, y: innerRect.origin.y + 115), font: NSFont.boldSystemFont(ofSize: 16), color: NSColor(red: 0.4, green: 0.9, blue: 0.6, alpha: 1.0))
            
        default:
            drawRoundedRect(ctx: ctx, rect: CGRect(x: innerRect.origin.x, y: innerRect.origin.y + 80, width: innerRect.width, height: 460), radius: 14, fillColor: CGColor(red: 0.06, green: 0.10, blue: 0.18, alpha: 1.0), strokeColor: CGColor(red: 0.25, green: 0.65, blue: 0.95, alpha: 0.9), lineWidth: 2)
            drawText(ctx: ctx, text: "THE LIVING PROTOCOL FOR THE AGENTIC ERA", point: CGPoint(x: innerRect.origin.x + 24, y: innerRect.origin.y + 495), font: NSFont.boldSystemFont(ofSize: 18), color: NSColor(red: 0.4, green: 0.85, blue: 1.0, alpha: 1.0))
            
            let finalPoints = [
                ("✦ One Document", "Standard Markdown superset that streams at token velocity."),
                ("✦ Three Native Platforms", "Native SwiftUI on iOS, Compose on Android, Web Components in IDEs."),
                ("✦ Error-Free Generations", "Formal Context-Free Grammars guarantee 100% valid syntax."),
                ("✦ Closed Interaction Loop", "Typed UI events inject structured state directly into agent memory.")
            ]
            for (fIdx, (ftitle, fdesc)) in finalPoints.enumerated() {
                let fy = innerRect.origin.y + 360 - CGFloat(fIdx * 75)
                let fBox = CGRect(x: innerRect.origin.x + 24, y: fy, width: innerRect.width - 48, height: 60)
                drawRoundedRect(ctx: ctx, rect: fBox, radius: 8, fillColor: CGColor(red: 0.10, green: 0.15, blue: 0.24, alpha: 1.0), strokeColor: nil)
                drawText(ctx: ctx, text: ftitle, point: CGPoint(x: fBox.origin.x + 16, y: fBox.origin.y + 34), font: NSFont.boldSystemFont(ofSize: 16), color: NSColor(red: 0.35, green: 0.85, blue: 1.0, alpha: 1.0))
                drawText(ctx: ctx, text: fdesc, point: CGPoint(x: fBox.origin.x + 16, y: fBox.origin.y + 12), font: NSFont.systemFont(ofSize: 14), color: NSColor.white)
            }
            
            let repoPill = CGRect(x: innerRect.origin.x + 24, y: innerRect.origin.y + 110, width: innerRect.width - 48, height: 50)
            drawRoundedRect(ctx: ctx, rect: repoPill, radius: 10, fillColor: CGColor(red: 0.15, green: 0.45, blue: 0.80, alpha: 0.9), strokeColor: CGColor(red: 0.4, green: 0.8, blue: 1.0, alpha: 1.0))
            drawText(ctx: ctx, text: "Build the Future with A-MDUI · github.com/anandsankarank/MD2UI", point: CGPoint(x: repoPill.origin.x + 40, y: repoPill.origin.y + 16), font: NSFont.boldSystemFont(ofSize: 16), color: NSColor.white)
        }
    }
}

func renderFrame(timeSec: Double) -> CVPixelBuffer? {
    // Frame-perfect matching: Find the scheduled statement whose audio covers timeSec
    guard let activeStmt = scheduledStatements.first(where: { timeSec >= $0.startSec && timeSec < $0.endSec }) ?? scheduledStatements.last else {
        return nil
    }
    let sceneIdx = activeStmt.sceneIdx
    let activePtIdx = activeStmt.stmtIdx
    let scene = scenes[sceneIdx]
    
    var pixelBuffer: CVPixelBuffer?
    let status = CVPixelBufferCreate(kCFAllocatorDefault, 1920, 1080, kCVPixelFormatType_32ARGB, bufferAttributes as CFDictionary, &pixelBuffer)
    guard status == kCVReturnSuccess, let buffer = pixelBuffer else { return nil }
    
    CVPixelBufferLockBaseAddress(buffer, [])
    defer { CVPixelBufferUnlockBaseAddress(buffer, []) }
    
    let baseAddress = CVPixelBufferGetBaseAddress(buffer)
    let colorSpace = CGColorSpaceCreateDeviceRGB()
    guard let ctx = CGContext(
        data: baseAddress,
        width: 1920,
        height: 1080,
        bitsPerComponent: 8,
        bytesPerRow: CVPixelBufferGetBytesPerRow(buffer),
        space: colorSpace,
        bitmapInfo: CGImageAlphaInfo.noneSkipFirst.rawValue
    ) else { return nil }
    
    // 1. Deep Midnight Background
    drawRoundedRect(ctx: ctx, rect: CGRect(x: 0, y: 0, width: 1920, height: 1080), radius: 0, fillColor: CGColor(red: 0.04, green: 0.05, blue: 0.08, alpha: 1.0), strokeColor: nil)
    
    // 2. Act Category Pill (Dynamically sized to fit full content with comfortable padding)
    let actFont = NSFont.boldSystemFont(ofSize: 13)
    let actTextSize = (scene.act as NSString).size(withAttributes: [.font: actFont])
    let actPillWidth = max(280.0, actTextSize.width + 50.0)
    let actPill = CGRect(x: 80, y: 980, width: actPillWidth, height: 36)
    drawRoundedRect(ctx: ctx, rect: actPill, radius: 18, fillColor: CGColor(red: 0.08, green: 0.16, blue: 0.28, alpha: 0.9), strokeColor: CGColor(red: 0.25, green: 0.55, blue: 0.95, alpha: 0.8), lineWidth: 1.5)
    drawText(ctx: ctx, text: scene.act, point: CGPoint(x: 104, y: 991), font: actFont, color: NSColor(red: 0.40, green: 0.80, blue: 1.0, alpha: 1.0))
    
    // 3. Scene Hero Title
    drawText(ctx: ctx, text: scene.title, point: CGPoint(x: 80, y: 915), font: NSFont.systemFont(ofSize: 38, weight: .heavy), color: NSColor.white)
    
    // 4. Left Column: Statement Cards
    let leftContainerRect = CGRect(x: 80, y: 140, width: 800, height: 710)
    drawRoundedRect(ctx: ctx, rect: leftContainerRect, radius: 18, fillColor: CGColor(red: 0.08, green: 0.11, blue: 0.17, alpha: 0.9), strokeColor: CGColor(red: 0.2, green: 0.28, blue: 0.42, alpha: 0.8), lineWidth: 1.5)
    
    let leftHeader = CGRect(x: 80, y: 802, width: 800, height: 48)
    drawRoundedRect(ctx: ctx, rect: leftHeader, radius: 18, fillColor: CGColor(red: 0.06, green: 0.08, blue: 0.13, alpha: 1.0), strokeColor: nil)
    drawText(ctx: ctx, text: "KEY CRITICAL POINTS (ACTUAL HARNESS REALITY)", point: CGPoint(x: 105, y: 818), font: NSFont.monospacedSystemFont(ofSize: 13, weight: .bold), color: NSColor(red: 0.45, green: 0.75, blue: 1.0, alpha: 1.0))
    
    var ptY: CGFloat = 720
    for (ptIdx, stmt) in scene.statements.enumerated() {
        let isCurrent = ptIdx == activePtIdx
        let isPast = ptIdx < activePtIdx
        
        let rowRect = CGRect(x: 100, y: ptY - 80, width: 760, height: 110)
        let rowFill = isCurrent ? CGColor(red: 0.12, green: 0.22, blue: 0.38, alpha: 0.9) : (isPast ? CGColor(red: 0.08, green: 0.11, blue: 0.17, alpha: 0.6) : CGColor(red: 0.06, green: 0.08, blue: 0.12, alpha: 0.4))
        let rowStroke = isCurrent ? CGColor(red: 0.35, green: 0.75, blue: 1.0, alpha: 1.0) : (isPast ? CGColor(red: 0.2, green: 0.5, blue: 0.3, alpha: 0.6) : CGColor(red: 0.14, green: 0.18, blue: 0.26, alpha: 0.5))
        
        drawRoundedRect(ctx: ctx, rect: rowRect, radius: 12, fillColor: rowFill, strokeColor: rowStroke, lineWidth: isCurrent ? 2.5 : 1.0)
        
        let badgeIcon = isPast ? "✓" : (isCurrent ? "▶" : "○")
        let badgeColor = isPast ? NSColor(red: 0.3, green: 0.85, blue: 0.5, alpha: 1.0) : (isCurrent ? NSColor(red: 0.4, green: 0.8, blue: 1.0, alpha: 1.0) : NSColor(white: 0.5, alpha: 0.6))
        drawText(ctx: ctx, text: badgeIcon, point: CGPoint(x: 118, y: ptY - 32), font: NSFont.systemFont(ofSize: 22, weight: .heavy), color: badgeColor)
        
        let textColor = isCurrent ? NSColor.white : (isPast ? NSColor(white: 0.85, alpha: 0.9) : NSColor(white: 0.55, alpha: 0.5))
        let textFont = isCurrent ? NSFont.systemFont(ofSize: 18, weight: .bold) : NSFont.systemFont(ofSize: 17, weight: .regular)
        drawWrappedText(ctx: ctx, text: stmt.bullet, rect: CGRect(x: 155, y: ptY - 80, width: 680, height: 90), font: textFont, color: textColor)
        
        ptY -= 135
    }
    
    // 5. Right Column: Statement-Synchronized Visual UI Renderer
    let rightCardRect = CGRect(x: 910, y: 140, width: 930, height: 710)
    renderVisualUI(ctx: ctx, sceneIdx: sceneIdx, activePtIdx: activePtIdx, rect: rightCardRect, timeSec: timeSec)
    
    // 6. Global Bottom Progress Bar & Footer
    drawRoundedRect(ctx: ctx, rect: CGRect(x: 0, y: 0, width: 1920, height: 14), radius: 0, fillColor: CGColor(red: 0.10, green: 0.14, blue: 0.22, alpha: 1.0), strokeColor: nil)
    let progWidth = CGFloat(timeSec / totalDuration) * 1920.0
    drawRoundedRect(ctx: ctx, rect: CGRect(x: 0, y: 0, width: progWidth, height: 14), radius: 0, fillColor: CGColor(red: 0.24, green: 0.62, blue: 0.98, alpha: 1.0), strokeColor: nil)
    
    drawText(ctx: ctx, text: "A-MDUI · One Document. Three Native Platforms. Zero Rebuilds.", point: CGPoint(x: 80, y: 50), font: NSFont.systemFont(ofSize: 20, weight: .bold), color: NSColor(white: 1.0, alpha: 0.7))
    drawText(ctx: ctx, text: "https://github.com/anandsankarank/MD2UI", point: CGPoint(x: 1390, y: 50), font: NSFont.monospacedSystemFont(ofSize: 20, weight: .bold), color: NSColor(red: 0.38, green: 0.74, blue: 0.98, alpha: 1.0))
    
    return pixelBuffer
}

// 4. Video Frame Encoding Loop
let fps = 30
let totalFrames = Int(totalDuration * Double(fps))
print("Rendering \(totalFrames) statement-synchronized frames at \(fps) FPS...")

var frameCount = 0
while frameCount < totalFrames {
    if writerInput.isReadyForMoreMediaData {
        let currentTimeSec = Double(frameCount) / Double(fps)
        let presentationTime = CMTime(value: CMTimeValue(frameCount), timescale: CMTimeScale(fps))
        if let buffer = renderFrame(timeSec: currentTimeSec) {
            adaptor.append(buffer, withPresentationTime: presentationTime)
        }
        frameCount += 1
        if frameCount % 300 == 0 || frameCount == totalFrames {
            let pct = Int(Double(frameCount) / Double(totalFrames) * 100)
            print("Encoding statement-synchronized video: \(pct)% (\(frameCount)/\(totalFrames) frames)")
        }
    } else {
        Thread.sleep(forTimeInterval: 0.005)
    }
}

writerInput.markAsFinished()
let videoSema = DispatchSemaphore(value: 0)
writer.finishWriting {
    videoSema.signal()
}
videoSema.wait()
print("Raw statement-synchronized video track encoded.")

print("\n--- 4. Muxing Video & Audio into Final MP4 ---")
let finalOutputURL = URL(fileURLWithPath: FileManager.default.currentDirectoryPath).appendingPathComponent("amdui_harness_explainer.mp4")
try? FileManager.default.removeItem(at: finalOutputURL)

let finalComp = AVMutableComposition()
let finalVideoTrack = finalComp.addMutableTrack(withMediaType: .video, preferredTrackID: kCMPersistentTrackID_Invalid)!
let finalAudioTrack = finalComp.addMutableTrack(withMediaType: .audio, preferredTrackID: kCMPersistentTrackID_Invalid)!

let videoAsset = AVURLAsset(url: rawVideoURL)
let audioAsset = AVURLAsset(url: combinedAudioURL)

if let vTrack = videoAsset.tracks(withMediaType: .video).first {
    try finalVideoTrack.insertTimeRange(CMTimeRange(start: .zero, duration: videoAsset.duration), of: vTrack, at: .zero)
}
if let aTrack = audioAsset.tracks(withMediaType: .audio).first {
    let dur = min(CMTimeGetSeconds(videoAsset.duration), CMTimeGetSeconds(audioAsset.duration))
    try finalAudioTrack.insertTimeRange(CMTimeRange(start: .zero, duration: CMTime(seconds: dur, preferredTimescale: 600)), of: aTrack, at: .zero)
}

let finalExport = AVAssetExportSession(asset: finalComp, presetName: AVAssetExportPresetHighestQuality)!
finalExport.outputURL = finalOutputURL
finalExport.outputFileType = .mp4
let finalSema = DispatchSemaphore(value: 0)
finalExport.exportAsynchronously {
    finalSema.signal()
}
finalSema.wait()

let finalSize = (try? FileManager.default.attributesOfItem(atPath: finalOutputURL.path)[.size] as? Int64) ?? 0
print("\n✅ Final video generated successfully!")
print("Path: \(finalOutputURL.path)")
print("File Size: \(Double(finalSize) / (1024 * 1024)) MB")
print("Resolution: 1920x1080 Full HD @ 30 FPS")
print("Voice: Christopher Neural (en-US-ChristopherNeural - amdui_story_video voice)")
