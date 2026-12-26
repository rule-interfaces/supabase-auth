public import HTTP
public import HTTP_Router_Interface
public import Interface

extension SupabaseAuthContracts.API.Admin {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Sso: Sso.Interface, Sendable {
        public protocol Interface {
            var providers: SupabaseAuthContracts.API.Admin.Sso.Providers { get }
        }
    }
}

extension SupabaseAuthContracts.API.Admin.Sso: HTTP.Interface {}
