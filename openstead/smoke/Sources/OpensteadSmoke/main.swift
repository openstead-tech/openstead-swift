import Foundation
import Supabase

struct Fixture: Decodable, Sendable {
    let id: Int
    let marker: String
}

let environment = ProcessInfo.processInfo.environment
let client = SupabaseClient(
    supabaseURL: URL(string: environment["OPENSTEAD_URL"]!)!,
    supabaseKey: environment["OPENSTEAD_PUBLISHABLE_KEY"]!
)
let rows: [Fixture] = try await client
    .from("openstead_connect_sdk_probe")
    .select("id,marker")
    .limit(2)
    .execute()
    .value
precondition(rows.count == 1 && rows[0].id == 27 && rows[0].marker == "studio-sdk-isolated")
print("Swift SDK read the expected Openstead Studio fixture")
