//
//  SampleView.swift
//  DemoMarkdownUI
//
//  Created by Anand Sankaran on 8/18/26.
//

import SwiftUI
import AMarkdownUI

struct SampleView: View {
    @State private var toastMessage: String?
    @State private var toastTimer: DispatchWorkItem?
    @State private var selectedTab: Int = 1

    init() {
        #if os(iOS)
        let navBarAppearance = UINavigationBarAppearance()
        navBarAppearance.configureWithDefaultBackground()
        UINavigationBar.appearance().standardAppearance = navBarAppearance
        UINavigationBar.appearance().scrollEdgeAppearance = navBarAppearance
        UINavigationBar.appearance().compactAppearance = navBarAppearance

        let tabBarAppearance = UITabBarAppearance()
        tabBarAppearance.configureWithDefaultBackground()
        UITabBar.appearance().standardAppearance = tabBarAppearance
        UITabBar.appearance().scrollEdgeAppearance = tabBarAppearance
        #endif
    }

    var body: some View {
        ZStack(alignment: .top) {
            TabView(selection: $selectedTab) {
                DemoDocumentTab(
                    title: "Syntax Guide",
                    subtitle: "Reference Documentation",
                    systemImage: "book.pages",
                    filename: "Guide",
                    ext: "mdui",
                    preload: selectedTab == 0,
                    onAction: showActionToast
                )
                .tabItem {
                    Label("Guide", systemImage: "book.pages")
                }
                .tag(0)

                DemoDocumentTab(
                    title: "Showcase",
                    subtitle: "Full Feature Tour",
                    systemImage: "sparkles",
                    filename: "Showcase",
                    ext: "mdui",
                    preload: selectedTab == 1,
                    onAction: showActionToast
                )
                .tabItem {
                    Label("Showcase", systemImage: "sparkles")
                }
                .tag(1)

                ExamplesTab(
                    preload: selectedTab == 2,
                    onAction: showActionToast
                )
                .tabItem {
                    Label("Examples", systemImage: "square.stack.3d.up.fill")
                }
                .tag(2)

                AIChatTab(
                    onAction: showActionToast
                )
                .tabItem {
                    Label("AI Chat", systemImage: "bubble.left.and.bubble.right.fill")
                }
                .tag(3)
            }
            #if os(iOS)
            .toolbarBackground(.visible, for: .tabBar)
            .toolbarBackground(Color(uiColor: .systemBackground), for: .tabBar)
            #endif

            // Action feedback banner HUD
            if let toastMessage {
                ActionToastHUD(message: toastMessage) {
                    withAnimation(.easeInOut(duration: 0.25)) {
                        self.toastMessage = nil
                    }
                }
                .transition(.move(edge: .top).combined(with: .opacity))
                .padding(.top, 12)
                .zIndex(999)
            }
        }
    }

    private func showActionToast(_ message: String) {
        toastTimer?.cancel()
        withAnimation(.spring(response: 0.35, dampingFraction: 0.75)) {
            self.toastMessage = message
        }
        let work = DispatchWorkItem {
            withAnimation(.easeInOut(duration: 0.25)) {
                self.toastMessage = nil
            }
        }
        toastTimer = work
        DispatchQueue.main.asyncAfter(deadline: .now() + 3.0, execute: work)
    }
}

// MARK: - Example Demo Navigation Destinations

enum ExampleDemo: String, Identifiable, CaseIterable {
    case store
    case albums
    case dashboard
    case checkout
    case todo
    case survey
    case fintechSocial

    var id: String { rawValue }

    var title: String {
        switch self {
        case .store: return "Store Demo"
        case .albums: return "Albums & Loops"
        case .dashboard: return "Executive Dashboard"
        case .checkout: return "Cart & Checkout"
        case .todo: return "Todo Task List"
        case .survey: return "Appointment Survey"
        case .fintechSocial: return "Fintech Social"
        }
    }

    var subtitle: String {
        switch self {
        case .store: return "Global Broadband Flow"
        case .albums: return "Dynamic Looped Records"
        case .dashboard: return "KPIs & Short Forms"
        case .checkout: return "Retail Bag & Multi-Step Payment"
        case .todo: return "Dynamic Tasks, Toggles & Live Summary"
        case .survey: return "Paginated Question Wizard & Scoped Validation"
        case .fintechSocial: return "Dual-Surface Portfolio Feeds"
        }
    }

    var filename: String {
        switch self {
        case .store: return "Sample"
        case .albums: return "AlbumSample"
        case .dashboard: return "Dashboard"
        case .checkout: return "Checkout"
        case .todo: return "Todo"
        case .survey: return "AppointmentSurvey"
        case .fintechSocial: return "FintechSocial"
        }
    }

    var ext: String { "mdui" }
}

// MARK: - Examples Tab (Lists Examples with MarkdownUI Syntax)

struct ExamplesTab: View {
    var preload: Bool = false
    let onAction: (String) -> Void
    @State private var selectedExample: ExampleDemo?

    var body: some View {
        NavigationStack {
            DemoDocumentContentView(
                title: "Examples",
                subtitle: "Case Studies & Workflows",
                filename: "Examples",
                ext: "mdui",
                preload: preload,
                onAction: onAction,
                onNavigate: { example in
                    selectedExample = example
                }
            )
            .navigationDestination(item: $selectedExample) { demo in
                DemoDocumentContentView(
                    title: demo.title,
                    subtitle: demo.subtitle,
                    filename: demo.filename,
                    ext: demo.ext,
                    preload: true,
                    onAction: onAction
                )
            }
        }
    }
}

// MARK: - Generic Demo Document Tab

struct DemoDocumentTab: View {
    let title: String
    let subtitle: String
    let systemImage: String
    let filename: String
    let ext: String
    var preload: Bool = false
    let onAction: (String) -> Void

    var body: some View {
        NavigationStack {
            DemoDocumentContentView(
                title: title,
                subtitle: subtitle,
                filename: filename,
                ext: ext,
                preload: preload,
                onAction: onAction
            )
        }
    }
}

// MARK: - Document Content View (Preview / Markdown Source)

struct DemoDocumentContentView: View {
    let title: String
    let subtitle: String
    let filename: String
    let ext: String
    let onAction: (String) -> Void
    var onNavigate: ((ExampleDemo) -> Void)? = nil

    @State private var viewMode: ViewMode = .rendered
    @State private var content: String = ""
    @State private var selectedTheme: DemoTheme = .default
    @State private var colorSchemeOverride: ColorScheme? = nil
    @Environment(\.colorScheme) private var systemColorScheme
    /// Two-way data dict bridged into MarkdownView via `values: $mdData` or `.markdownValueById($mdData)`.
    @State private var mdData: [String: MarkdownVariable] = [:]

    enum DemoTheme: String, CaseIterable, Identifiable {
        case `default` = "Default"
        case fintechSocial = "Fintech Social"
        var id: String { rawValue }
    }

    private var isDark: Bool {
        (colorSchemeOverride ?? systemColorScheme) == .dark
    }

    private var pageBackground: Color {
        if selectedTheme == .fintechSocial || filename == "FintechSocial" {
            return isDark ? Color(red: 13 / 255.0, green: 16 / 255.0, blue: 22 / 255.0) : Color(red: 240 / 255.0, green: 244 / 255.0, blue: 248 / 255.0)
        }
        #if os(macOS)
        return Color(NSColor.windowBackgroundColor)
        #else
        return Color(UIColor.systemGroupedBackground)
        #endif
    }

    private var currentPalette: MarkdownColorPalette {
        if selectedTheme == .fintechSocial || filename == "FintechSocial" {
            return FintechSocialTheme.palette(isDark: isDark)
        }
        return .default
    }

    init(
        title: String,
        subtitle: String,
        filename: String,
        ext: String,
        preload: Bool = false,
        onAction: @escaping (String) -> Void,
        onNavigate: ((ExampleDemo) -> Void)? = nil
    ) {
        self.title = title
        self.subtitle = subtitle
        self.filename = filename
        self.ext = ext
        self.onAction = onAction
        self.onNavigate = onNavigate
        if preload {
            let initialContent = MarkdownDocumentLoader.load(named: filename, ext: ext)
            self._content = State(initialValue: initialContent)
        } else {
            self._content = State(initialValue: "")
        }
    }

    enum ViewMode: String, CaseIterable, Identifiable {
        case rendered = "Preview"
        case editor = "Live Edit"
        case split = "Split"
        var id: String { rawValue }
    }

    var body: some View {
        Group {
            switch viewMode {
            case .rendered:
                if content.isEmpty {
                    VStack(spacing: 12) {
                        ProgressView()
                            .controlSize(.regular)
                        Text("Loading \(title)...")
                            .font(.footnote)
                            .foregroundStyle(.secondary)
                    }
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                } else {
                    ScrollView {
                    MarkdownView(markdown: content, values: $mdData)
                        .markdownColorPalette(currentPalette)
                        .foregroundStyle(isDark ? Color(red: 248 / 255.0, green: 250 / 255.0, blue: 252 / 255.0) : currentPalette.color(for: .primary))
                        .markdownPadding()
                        .padding(.bottom, 80)
                        // Safe here: this MarkdownView is always embedded directly inside the
                        // ScrollView above, so LazyVStack has a real scrolling viewport to be
                        // lazy against. Defers off-screen block layout (e.g. Showcase.mdui's
                        // ~98 groups) instead of measuring/placing everything at launch.
                        .markdownLazyContent()
                        // Custom theme for statCard
                        .markdownGroupTheme(.custom("statCard")) { theme in
                            theme.backgroundColor = Color.teal.opacity(0.12)
                            theme.borderColor = Color.teal.opacity(0.35)
                            theme.borderWidth = 1.5
                            theme.cornerRadius = 14
                            theme.padding = EdgeInsets(top: 14, leading: 16, bottom: 14, trailing: 16)
                        }
                        // Full SwiftUI custom view decorator for promoCard
                        .markdownBlockStyle(.group, style: .custom("promoCard")) { config in
                            AdaptiveVStack(alignment: .leading, spacing: 14) {
                                config.content
                            }
                            .padding(20)
                            .frame(maxWidth: 720, alignment: .leading)
                            .background(
                                RoundedRectangle(cornerRadius: 18)
                                    .fill(
                                        LinearGradient(
                                            colors: [
                                                Color.purple.opacity(0.15),
                                                Color.blue.opacity(0.08)
                                            ],
                                            startPoint: .topLeading,
                                            endPoint: .bottomTrailing
                                         )
                                    )
                            )
                            .overlay(
                                RoundedRectangle(cornerRadius: 18)
                                    .stroke(
                                        LinearGradient(
                                            colors: [.purple.opacity(0.7), .blue.opacity(0.4), .pink.opacity(0.6)],
                                            startPoint: .topLeading,
                                            endPoint: .bottomTrailing
                                         ),
                                        lineWidth: 1.5
                                    )
                            )
                            .shadow(color: Color.purple.opacity(0.18), radius: 10, x: 0, y: 5)
                        }
                        // setState-aware event handler: drives ||| switch orderState
                        // and injects receipt data via the async setState callback.
                        .onMarkdownActionEvent { event, setState in
                            await handleActionEvent(event, setState: setState)
                            return true
                        }
                    }
                }
            case .editor:
                LiveMduiEditorView(
                    content: $content,
                    filename: "\(filename).\(ext)",
                    onReset: {
                        content = MarkdownDocumentLoader.load(named: filename, ext: ext)
                    }
                )
            case .split:
                GeometryReader { geo in
                    VStack(spacing: 0) {
                        LiveMduiEditorView(
                            content: $content,
                            filename: "\(filename).\(ext)",
                            onReset: {
                                content = MarkdownDocumentLoader.load(named: filename, ext: ext)
                            }
                        )
                        .frame(height: max(160, geo.size.height * 0.42))

                        Divider()

                        VStack(alignment: .leading, spacing: 4) {
                            HStack {
                                Label("Live Rendered UI", systemImage: "sparkles")
                                    .font(.caption2.weight(.semibold))
                                    .foregroundStyle(.secondary)
                                Spacer()
                                Text("Auto-Recomputed")
                                    .font(.caption2.weight(.semibold))
                                    .foregroundStyle(.green)
                            }
                            .padding(.horizontal, 12)
                            .padding(.top, 4)

                            ScrollView {
                                MarkdownView(markdown: content, values: $mdData)
                                    .id(content.hashValue)
                                    .markdownColorPalette(currentPalette)
                                    .foregroundStyle(isDark ? Color(red: 248 / 255.0, green: 250 / 255.0, blue: 252 / 255.0) : currentPalette.color(for: .primary))
                                    .markdownPadding()
                                    .padding(.bottom, 60)
                            }
                        }
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                    }
                }
            }
        }
        .environment(\.colorScheme, isDark ? .dark : .light)
        .background(pageBackground.ignoresSafeArea())
        .navigationTitle(title)
        #if os(iOS)
        .navigationBarTitleDisplayMode(.inline)
        .toolbarBackground(.visible, for: .navigationBar)
        .toolbarBackground(pageBackground, for: .navigationBar)
        #endif
        .toolbar {
            ToolbarItem(placement: .principal) {
                Picker("Display Mode", selection: $viewMode) {
                    ForEach(ViewMode.allCases) { mode in
                        Text(mode.rawValue).tag(mode)
                    }
                }
                .pickerStyle(.segmented)
                .frame(maxWidth: 220)
            }
            ToolbarItem(placement: .navigationBarTrailing) {
                Menu {
                    Picker("Theme", selection: $selectedTheme) {
                        ForEach(DemoTheme.allCases) { theme in
                            Text(theme.rawValue).tag(theme)
                        }
                    }
                    Picker("Appearance", selection: $colorSchemeOverride) {
                        Text("💻 System").tag(ColorScheme?.none)
                        Text("☀️ Light").tag(ColorScheme?.some(.light))
                        Text("🌙 Dark").tag(ColorScheme?.some(.dark))
                    }
                } label: {
                    Image(systemName: "paintpalette")
                }
            }
        }
        .preferredColorScheme(colorSchemeOverride)
        .onAppear {
            if content.isEmpty {
                content = MarkdownDocumentLoader.load(named: filename, ext: ext)
            }
        }
    }

    /// Handles all markdown action events.
    /// For `event:placeQuickOrder`, drives the `||| switch orderState` in the markdown
    /// through processing → completed using the async `setState` callback.
    private func handleActionEvent(
        _ event: MarkdownActionEvent,
        setState: MarkdownSetState
    ) async {
        switch event {
        case .submit(let id, let values):
            let summary = values
                .sorted(by: { $0.key < $1.key })
                .map { "\($0.key): \($0.value.displayValue)" }
                .joined(separator: ", ")
            onAction("Form [\(id)] submitted: \(summary)")

            if id == "checkoutForm" {
                let name = values["fullName"]?.displayValue.isEmpty == false ? (values["fullName"]?.displayValue ?? "Jane Doe") : "Jane Doe"
                await setState("fullName", .string(name))
                await setState("checkoutStep", "processing")
                if #available(iOS 17.0, macOS 14.0, *) {
                    AccessibilityNotification.Announcement(
                        "Authorizing retail payment."
                    ).post()
                }

                try? await Task.sleep(nanoseconds: 1_800_000_000)
                await setState("orderId", .string("RET-\(Int.random(in: 10000...99999))"))
                await setState("checkoutStep", "receipt")
                if #available(iOS 17.0, macOS 14.0, *) {
                    AccessibilityNotification.Announcement(
                        "Payment approved! Order receipt confirmed."
                    ).post()
                }
                onAction("Payment authorized! Order confirmed.")
            }

        case .event(let name, _):
            let lower = name.lowercased()
            if let onNavigate {
                if lower.contains("store") {
                    onNavigate(.store)
                    return
                } else if lower.contains("album") {
                    onNavigate(.albums)
                    return
                } else if lower.contains("dashboard") {
                    onNavigate(.dashboard)
                    return
                } else if lower.contains("checkout") || lower.contains("cart") {
                    onNavigate(.checkout)
                    return
                } else if lower.contains("todo") || lower.contains("task") {
                    onNavigate(.todo)
                    return
                } else if lower.contains("survey") || lower.contains("appointment") {
                    onNavigate(.survey)
                    return
                } else if lower.contains("fintech") {
                    onNavigate(.fintechSocial)
                    return
                }
            }

            if name == "placeQuickOrder" {
                // 1. Immediately switch to processing — markdown reacts before the await
                await setState("orderState", "processing")
                if #available(iOS 17.0, macOS 14.0, *) {
                    AccessibilityNotification.Announcement(
                        "Placing order. Authorizing and dispatching hardware replacement."
                    ).post()
                }
                onAction("Logistics gateway event [\(name)] received! Authorizing dispatch…")

                // 2. Simulate backend: validate stock, confirm dispatch
                try? await Task.sleep(nanoseconds: 2_500_000_000)

                // 3. Push all receipt fields as a single object — MarkdownView flattens it
                //    to receipt.id, receipt.total, receipt.eta, receipt.billingLast4 keys.
                await setState("receipt", [
                    "id":           "MDUI-8942-X",
                    "total":        "$49.00",
                    "eta":          "Tomorrow by 10:00 AM (Express Fleet)",
                    "billingLast4": "Visa •••• 4242"
                ])
                await setState("orderState", "completed")


                if #available(iOS 17.0, macOS 14.0, *) {
                    AccessibilityNotification.Announcement(
                        "Order confirmed and dispatched. Order ID #MDUI-8942-X."
                    ).post()
                }
                onAction("Order #MDUI-8942-X confirmed by backend! Receipt rendered.")
            } else {
                onAction("Action event received: [\(name)]")
            }
        }
    }
}

// MARK: - Live .mdui Editor View

struct LiveMduiEditorView: View {
    @Binding var content: String
    let filename: String
    var onReset: (() -> Void)? = nil
    @State private var copied: Bool = false

    var body: some View {
        VStack(spacing: 0) {
            HStack(spacing: 8) {
                Image(systemName: "pencil.and.outline")
                    .foregroundStyle(Color.accentColor)
                Text(filename)
                    .font(.system(.caption, design: .monospaced, weight: .bold))
                Spacer()
                Text("\(content.components(separatedBy: "\n").count) lines · \(content.utf8.count) B")
                    .font(.caption2.monospaced())
                    .foregroundStyle(.secondary)

                if let onReset {
                    Button("Reset") {
                        onReset()
                    }
                    .font(.caption2.weight(.medium))
                    .buttonStyle(.bordered)
                    .controlSize(.mini)
                }

                Button {
                    #if os(iOS)
                    UIPasteboard.general.string = content
                    #elseif os(macOS)
                    NSPasteboard.general.clearContents()
                    NSPasteboard.general.setString(content, forType: .string)
                    #endif
                    copied = true
                    DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {
                        copied = false
                    }
                } label: {
                    HStack(spacing: 3) {
                        Image(systemName: copied ? "checkmark" : "doc.on.doc")
                        Text(copied ? "Copied" : "Copy")
                    }
                    .font(.caption2.weight(.medium))
                }
                .buttonStyle(.bordered)
                .controlSize(.mini)
            }
            .padding(.horizontal, 12)
            .padding(.vertical, 8)
            .background(Color.secondary.opacity(0.08))

            Divider()

            TextEditor(text: $content)
                .font(.system(size: 13, design: .monospaced))
                .padding(8)
                #if os(iOS)
                .autocapitalization(.none)
                .disableAutocorrection(true)
                #endif
        }
        .background(Color.secondary.opacity(0.03))
    }
}

// MARK: - Action Toast HUD

struct ActionToastHUD: View {
    let message: String
    let onDismiss: () -> Void

    var body: some View {
        HStack(spacing: 10) {
            Image(systemName: "bell.badge.fill")
                .foregroundColor(.orange)
            Text(message)
                .font(.footnote.weight(.medium))
                .lineLimit(2)
            Spacer()
            Button(action: onDismiss) {
                Image(systemName: "xmark.circle.fill")
                    .foregroundColor(.secondary)
            }
            .buttonStyle(.plain)
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 12)
        .background(.ultraThinMaterial)
        .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
        .shadow(color: Color.black.opacity(0.12), radius: 10, x: 0, y: 4)
        .padding(.horizontal, 16)
    }
}

// MARK: - Sample App Theme Override: Fintech Social

enum FintechSocialTheme {
    private static func rgb(_ r: Double, _ g: Double, _ b: Double) -> Color {
        Color(red: r / 255.0, green: g / 255.0, blue: b / 255.0)
    }

    static let lightPalette = MarkdownColorPalette([
        "primary": rgb(15, 23, 42),                 // Deep obsidian-slate (#0F172A)
        "primaryContainer": rgb(232, 238, 246),        // Soft ice-slate container (#E8EEF6)
        "secondary": rgb(71, 91, 118),               // Tailored slate-blue (#475B76, 6.4:1 contrast)
        "secondaryContainer": rgb(220, 230, 242),      // Light slate pill container (#DCE6F2)
        "accent": rgb(30, 64, 175),                  // Executive cobalt (#1E40AF) - signature fintech accent!
        "tertiary": rgb(201, 61, 91),                // Ruby crimson (#C93D5B)
        "tertiaryContainer": rgb(254, 226, 226),      // Pale crimson container (#FEE2E2)
        "background": rgb(240, 244, 248),            // Cool ice-slate canvas (#F0F4F8)
        "surface": rgb(255, 255, 255),               // Crisp white card surface (#FFFFFF)
        "cardBackground": rgb(255, 255, 255),        // Crisp white card surface (#FFFFFF)
        "border": rgb(203, 215, 230),                // Crisp slate-blue hairline border (#CBD7E6)
        "cardBorder": rgb(203, 215, 230),            // Distinctive cool border (#CBD7E6)
        "defaultBackground": rgb(255, 255, 255),     // Selection cards unselected
        "selectedBackground": rgb(235, 242, 252),    // Tinted cobalt-slate selected pill
        "defaultTextColor": rgb(15, 23, 42),         // Obsidian-slate text
        "selectedTextColor": rgb(30, 64, 175),       // Executive cobalt active text
        "codeBackground": rgb(238, 242, 248),        // Cool slate code background
        "codeText": rgb(15, 23, 42),                 // High-contrast code text
        "shadow": Color(red: 24 / 255.0, green: 40 / 255.0, blue: 68 / 255.0).opacity(0.06), // Navy tint shadow
        "slateCard": rgb(86, 106, 136)               // Preserved for elevated slate feed blocks
    ])

    static let darkPalette = MarkdownColorPalette([
        "primary": rgb(248, 250, 252),
        "primaryContainer": rgb(38, 45, 58),
        "secondary": rgb(142, 174, 214),
        "secondaryContainer": rgb(32, 44, 62),
        "accent": rgb(125, 195, 252),
        "tertiary": rgb(222, 74, 106),
        "tertiaryContainer": rgb(78, 22, 36),
        "background": rgb(13, 16, 22),
        "surface": rgb(28, 39, 58),
        "cardBackground": rgb(28, 39, 58),
        "border": rgb(48, 56, 70),
        "cardBorder": rgb(68, 86, 116),
        "defaultBackground": rgb(28, 39, 58),
        "selectedBackground": rgb(44, 62, 90),
        "defaultTextColor": rgb(244, 246, 250),
        "selectedTextColor": rgb(255, 255, 255),
        "codeBackground": rgb(24, 29, 38),
        "codeText": rgb(248, 250, 252),
        "neutralBackground": rgb(28, 39, 58),
        "neutralBorder": rgb(48, 56, 70),
        "positiveBackground": rgb(19, 47, 39),
        "positiveBorder": rgb(49, 196, 141),
        "negativeBackground": rgb(59, 18, 25),
        "negativeBorder": rgb(249, 128, 128),
        "shadow": Color.black.opacity(0.3),
        "slateCard": rgb(28, 39, 58)
    ])

    static func palette(isDark: Bool) -> MarkdownColorPalette {
        isDark ? darkPalette : lightPalette
    }
}

// MARK: - Document Loader Helper

enum MarkdownDocumentLoader {
    private static var cache: [String: String] = [:]
    private static let lock = NSLock()

    static func load(named filename: String, ext: String = "amdui") -> String {
        let cacheKey = "\(filename).\(ext)"
        lock.lock()
        if let cached = cache[cacheKey] {
            lock.unlock()
            return cached
        }
        lock.unlock()

        // Search candidates: requested ext, followed by canonical amdui and legacy mdui/md
        var extensions = [ext]
        for fallback in ["amdui", "mdui", "md"] {
            if !extensions.contains(fallback) {
                extensions.append(fallback)
            }
        }

        // Subdirectories to check
        let subdirectories = ["samples/mdui", "sample/mdui", "mdui", "samples", "sample", ""]

        // 1. Fast path: Check Bundle.main
        for subDir in subdirectories {
            let sub = subDir.isEmpty ? nil : subDir
            for testExt in extensions {
                if let url = Bundle.main.url(forResource: filename, withExtension: testExt, subdirectory: sub),
                   let content = try? String(contentsOf: url, encoding: .utf8), !content.isEmpty {
                    lock.lock()
                    cache[cacheKey] = content
                    lock.unlock()
                    return content
                }
            }
        }

        // 2. Direct bundle resource path check
        if let bundlePath = Bundle.main.resourcePath {
            for subDir in subdirectories {
                let prefix = subDir.isEmpty ? bundlePath : (bundlePath as NSString).appendingPathComponent(subDir)
                for testExt in extensions {
                    let fullPath = (prefix as NSString).appendingPathComponent("\(filename).\(testExt)")
                    if let content = try? String(contentsOfFile: fullPath, encoding: .utf8), !content.isEmpty {
                        lock.lock()
                        cache[cacheKey] = content
                        lock.unlock()
                        return content
                    }
                }
            }
        }

        // 3. Local filesystem direct check (development & simulator)
        var searchDir = URL(fileURLWithPath: #filePath).deletingLastPathComponent()
        for _ in 0..<5 {
            for subDir in ["samples/mdui", "sample/mdui", "mdui", ""] {
                let dir = subDir.isEmpty ? searchDir : searchDir.appendingPathComponent(subDir)
                for testExt in extensions {
                    let candidate = dir.appendingPathComponent("\(filename).\(testExt)")
                    if let content = try? String(contentsOf: candidate, encoding: .utf8), !content.isEmpty {
                        lock.lock()
                        cache[cacheKey] = content
                        lock.unlock()
                        return content
                    }
                }
            }
            searchDir = searchDir.deletingLastPathComponent()
        }

        // 4. Fallback for Xcode Preview Host environments ONLY
        if ProcessInfo.processInfo.environment["XCODE_RUNNING_FOR_PREVIEWS"] == "1" {
            for bundle in Bundle.allBundles {
                for subDir in subdirectories {
                    let sub = subDir.isEmpty ? nil : subDir
                    for testExt in extensions {
                        if let url = bundle.url(forResource: filename, withExtension: testExt, subdirectory: sub),
                           let content = try? String(contentsOf: url, encoding: .utf8), !content.isEmpty {
                            lock.lock()
                            cache[cacheKey] = content
                            lock.unlock()
                            return content
                        }
                    }
                }
            }
        }

        return "# Document Not Found\nCould not load `\(filename).\(ext)` from bundle or file system."
    }
}

#Preview("Showcase Tab") {
    DemoDocumentTab(
        title: "Showcase",
        subtitle: "Full Feature Tour",
        systemImage: "sparkles",
        filename: "Showcase",
        ext: "mdui",
        onAction: { _ in }
    )
}

#Preview("Full App") {
    SampleView()
}

