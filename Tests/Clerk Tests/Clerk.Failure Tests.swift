import Byte
import Clerk
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import Testing

#if HTTPClient
    import HTTP_Client
    import HTTP_Client_Interface
#endif

@Suite struct `Clerk.Failure Tests` {}

extension `Clerk.Failure Tests` {
    @Test
    func `a reply that cannot be read fails as unreadable`() async {
        let api = Clerk.API(sending: { _ in
            HTTP.Router.Response(status: .ok, headers: [], content: "Bad Gateway".utf8.map(Byte.init(bitPattern:)))
        })

        await #expect(throws: Clerk.Failure.unreadable) {
            _ = try await Clerk.Path(api).instance.get()
        }
    }

    #if HTTPClient
        @Test
        func `a call that reaches no server fails as unreachable`() async {
            let network = HTTP.Client { _ throws(HTTP.Client.Error) in throw .unreachable }

            await #expect(throws: Clerk.Failure.unreachable) {
                _ = try await Clerk.Path(Clerk.API(over: network)).instance.get()
            }
        }
    #endif
}
