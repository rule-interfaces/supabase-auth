public import HTTP
public import HTTP_Router_Interface
public import Interface

extension SupabaseAuthContracts.API.User {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Oauth: Oauth.Interface, Sendable {
        public protocol Interface {
            var grants: SupabaseAuthContracts.API.User.Oauth.Grants { get }
        }
    }
}

extension SupabaseAuthContracts.API.User.Oauth: HTTP.Interface {}
