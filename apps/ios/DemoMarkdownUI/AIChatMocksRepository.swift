//
//  AIChatMocksRepository.swift
//  DemoMarkdownUI
//
//  Central shared repository for AI Chat simulated starter prompts,
//  action display messages, and interactive .mdui mock responses
//  loaded directly from samples/mdui/mocks.json.
//

import Foundation

public struct AIChatMockStarter: Decodable, Sendable {
    public let id: String
    public let label: String
    public let prompt: String
    public let keywords: [String]
}

public struct AIChatMockActionDef: Decodable, Sendable {
    public let action: String
    public let displayMessage: String
    public let response: String
}

public struct AIChatMockScenario: Decodable, Sendable {
    public let id: String
    public let keywords: [String]
    public let initialResponse: String
    public let actions: [AIChatMockActionDef]
}

public struct AIChatMocksData: Decodable, Sendable {
    public let starters: [AIChatMockStarter]
    public let scenarios: [AIChatMockScenario]
}

public final class AIChatMocksRepository: @unchecked Sendable {
    public static let shared = AIChatMocksRepository()

    public private(set) var data: AIChatMocksData

    private init() {
        if let loaded = Self.loadFromDiskOrBundle() {
            self.data = loaded
        } else {
            self.data = Self.fallbackData()
        }
    }

    public var starters: [AIChatMockStarter] {
        data.starters
    }

    /// Evaluates and sets @sendMessage data-binding based on form details.
    /// When @sendMessage is already set, uses it.
    /// When the action is performed, sets sendMessage based on form details (e.g. "Order 2 units of Pro Wireless Headphones").
    /// If sendMessage is empty, shows the button action name.
    public func resolveActionMessageAndState(
        for action: String,
        state: [String: String],
        actionLabel: String? = nil
    ) -> (displayMessage: String, updatedState: [String: String]) {
        var mutableState = state

        // 1. If @sendMessage was already explicitly set to a non-empty string, use it
        if let existing = mutableState["sendMessage"]?.trimmingCharacters(in: .whitespacesAndNewlines),
           !existing.isEmpty {
            return (existing, mutableState)
        }

        // 2. When action is performed, set sendMessage based on form details
        var derivedMessage = ""

        // Check scenarios for matching action template (e.g. "Order {{qty|1}} units of {{selectedProduct}}")
        for scenario in data.scenarios {
            for actDef in scenario.actions {
                if actDef.action.lowercased() == action.lowercased() {
                    let interpolated = Self.interpolate(template: actDef.displayMessage, with: mutableState)
                    if !interpolated.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
                        derivedMessage = interpolated
                        break
                    }
                }
            }
            if !derivedMessage.isEmpty { break }
        }

        // Form detail heuristics fallback
        if derivedMessage.isEmpty {
            if let prod = mutableState["selectedProduct"], !prod.isEmpty {
                let qty = mutableState["qty"] ?? "1"
                derivedMessage = "Order \(qty) units of \(prod)"
            } else if let dest = mutableState["destination"], !dest.isEmpty {
                let pax = mutableState["passengers"] ?? "2"
                let cabin = (mutableState["cabin"] ?? "business").capitalized
                derivedMessage = "Search available flights to \(dest) for \(pax) passenger(s) in \(cabin) class"
            } else if let flight = mutableState["selectedFlight"], !flight.isEmpty {
                let seat = mutableState["seatPref"] ?? "Window"
                derivedMessage = "Issue instant boarding pass for flight \(flight) with \(seat) seat preference"
            }
        }

        // If derivedMessage was created from form details, bind it to @sendMessage
        if !derivedMessage.isEmpty {
            mutableState["sendMessage"] = derivedMessage
            return (derivedMessage, mutableState)
        }

        // 3. When sendMessage is empty, show the button action name
        let buttonActionName: String = {
            if let label = actionLabel?.trimmingCharacters(in: .whitespacesAndNewlines),
               !label.isEmpty, !label.contains("→") {
                return label.replacingOccurrences(of: #"[\[\]]"#, with: "", options: .regularExpression)
            }
            let clean = action
                .replacingOccurrences(of: "([a-z])([A-Z])", with: "$1 $2", options: .regularExpression)
                .replacingOccurrences(of: "_", with: " ")
                .replacingOccurrences(of: "-", with: " ")
                .capitalized
            return clean.isEmpty ? "Continue" : clean
        }()

        return (buttonActionName, mutableState)
    }

    /// Convenience accessor for resolving display message
    public func displayMessage(for action: String, state: [String: String], actionLabel: String? = nil) -> String {
        return resolveActionMessageAndState(for: action, state: state, actionLabel: actionLabel).displayMessage
    }

    /// Resolves the simulated .mdui response for a user prompt or submitted action.
    public func resolveResponse(for userText: String, actionPayload: (action: String, state: [String: String])?) -> String {
        if let actionPayload {
            let act = actionPayload.action.lowercased()
            let st = actionPayload.state

            // Check if any scenario action matches
            for scenario in data.scenarios {
                for actDef in scenario.actions {
                    if actDef.action.lowercased() == act {
                        // If multiple actions share "submit", disambiguate by state keys
                        if act == "submit" {
                            if scenario.id == "natal_chart" && (st["dob"] != nil || st["place_of_birth"] != nil) {
                                return Self.interpolate(template: actDef.response, with: st)
                            }
                            if scenario.id == "tech_store" && (st["selectedProduct"] != nil || st["qty"] != nil) {
                                return Self.interpolate(template: actDef.response, with: st)
                            }
                            if scenario.id == "account_signup" && (st["workEmail"] != nil || st["accountType"] != nil) {
                                return Self.interpolate(template: actDef.response, with: st)
                            }
                            if scenario.id == "doctor_appointment" && (st["doctor"] != nil || st["slot"] != nil) {
                                return Self.interpolate(template: actDef.response, with: st)
                            }
                            if scenario.id == "saas_telemetry" && (st["region"] != nil || st["nodes"] != nil) {
                                return Self.interpolate(template: actDef.response, with: st)
                            }
                        } else {
                            return Self.interpolate(template: actDef.response, with: st)
                        }
                    }
                }
            }

            // General action fallback confirmation
            let summary = st.sorted(by: { $0.key < $1.key }).map { "- **\($0.key)**: `\($0.value)`" }.joined(separator: "\n")
            return """
            ::: positiveCard
            ### ✅ Action Processed: `\(actionPayload.action)`
            \(summary.isEmpty ? "- Status: Verified" : summary)
            :::
            """
        }

        // Match initial scenario by text keywords
        let lower = userText.lowercased()
        for scenario in data.scenarios {
            if scenario.keywords.contains(where: { lower.contains($0) }) {
                return scenario.initialResponse
            }
        }

        // Default initial flight concierge fallback
        if let first = data.scenarios.first {
            return first.initialResponse
        }
        return """
        ::: card
        ### 🤖 A-MDUI Assistant Ready
        Type any prompt (e.g. flight booking, tech store, signup form, or telemetry dashboard) to generate native generative UI components.
        :::
        """
    }

    /// Replaces `{{key|default}}` or `{{key}}` tokens with actual submitted state values.
    private static func interpolate(template: String, with state: [String: String]) -> String {
        var output = template
        let regex = try? NSRegularExpression(pattern: #"\{\{\s*([a-zA-Z0-9_]+)(\|([^}]+))?\s*\}\}"#)
        if let regex {
            let nsStr = output as NSString
            let matches = regex.matches(in: output, range: NSRange(location: 0, length: nsStr.length)).reversed()
            for match in matches {
                guard match.numberOfRanges >= 2 else { continue }
                let key = nsStr.substring(with: match.range(at: 1))
                let defVal = match.numberOfRanges >= 4 && match.range(at: 3).location != NSNotFound
                    ? nsStr.substring(with: match.range(at: 3))
                    : ""
                let val = state[key] ?? defVal
                let fullRange = match.range(at: 0)
                output = (output as NSString).replacingCharacters(in: fullRange, with: val)
            }
        }
        return output
    }

    private static func loadFromDiskOrBundle() -> AIChatMocksData? {
        let decoder = JSONDecoder()

        // 1. Try Bundle.main resource search
        let subdirectories = ["samples/mdui", "sample/mdui", "mdui", "samples", "sample", ""]
        for subDir in subdirectories {
            let sub = subDir.isEmpty ? nil : subDir
            if let url = Bundle.main.url(forResource: "mocks", withExtension: "json", subdirectory: sub),
               let rawData = try? Data(contentsOf: url),
               let decoded = try? decoder.decode(AIChatMocksData.self, from: rawData) {
                return decoded
            }
        }

        // 2. Direct bundle resource path
        if let bundlePath = Bundle.main.resourcePath {
            for subDir in subdirectories {
                let full = subDir.isEmpty
                    ? (bundlePath as NSString).appendingPathComponent("mocks.json")
                    : (bundlePath as NSString).appendingPathComponent("\(subDir)/mocks.json")
                if let rawData = try? Data(contentsOf: URL(fileURLWithPath: full)),
                   let decoded = try? decoder.decode(AIChatMocksData.self, from: rawData) {
                    return decoded
                }
            }
        }

        // 3. Local filesystem fallback walking upward (Xcode previews & simulator debugging)
        var searchDir = URL(fileURLWithPath: #filePath).deletingLastPathComponent()
        for _ in 0..<6 {
            let testUrl = searchDir.appendingPathComponent("samples/mdui/mocks.json")
            if let rawData = try? Data(contentsOf: testUrl),
               let decoded = try? decoder.decode(AIChatMocksData.self, from: rawData) {
                return decoded
            }
            searchDir = searchDir.deletingLastPathComponent()
        }

        return nil
    }

    private static func fallbackData() -> AIChatMocksData {
        AIChatMocksData(
            starters: [
                AIChatMockStarter(id: "flight_booking", label: "✈️ Flight Booking", prompt: "Book a flight to Tokyo for 2 passengers with cabin upgrades", keywords: ["flight", "tokyo"]),
                AIChatMockStarter(id: "tech_store", label: "🛍️ Tech Store", prompt: "Show a tech store with filterable products and express checkout", keywords: ["store", "tech"]),
                AIChatMockStarter(id: "account_signup", label: "🔐 Account Signup", prompt: "Create a multi-step account registration form with Personal and Business EIN validation", keywords: ["account", "signup"]),
                AIChatMockStarter(id: "saas_telemetry", label: "📊 SaaS Telemetry", prompt: "Generate a SaaS executive revenue and P99 latency dashboard with charts", keywords: ["dashboard", "saas"])
            ],
            scenarios: []
        )
    }
}
