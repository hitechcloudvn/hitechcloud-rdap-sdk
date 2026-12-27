// Example: credentials come from HITECHCLOUD_RDAP_KEY.
// Run: swift run HiTechCloudRdapExample
import Foundation
import HiTechCloudRdap

@main
struct BasicExample {
    static func main() async {
        do {
            let client = try Rdap()
            let result = try await client.system.health()
            print(result)
        } catch let error as APIError {
            print("HTTP \(error.status) \(error.code ?? ""): \(error.message)")
        } catch {
            print(error)
        }
    }
}
