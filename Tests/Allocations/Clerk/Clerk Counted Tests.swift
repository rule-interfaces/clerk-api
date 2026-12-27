#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Byte
    import Clerk
    import Clerk_Contracts_2
    import Clerk_Types
    import Coder
    import Email
    import HTTP
    import HTTP_Router
    import Testing

    extension Allocations {
        @Test
        func `Waitlist entries added in bulk`() {
            let contract = ClerkContracts.API(sending: { (_: HTTP.Router.Request) async throws(Swift.Never) -> HTTP.Router.Response in
                HTTP.Router.Response(status: .ok, headers: [], content: [Byte(bitPattern: 0x7B), Byte(bitPattern: 0x7D)])
            })
            let bulk = Clerk.Path(contract).waitlistEntries.bulk
            let address = Coder.Text<Email.Address>("a@example.com", read: { try Email.Address($0) })
            let entries = [ClerkContracts2.WaitlistEntries.Bulk.Request.CreateBody(emailAddress: address)]
            Self.record(
                "Clerk.Path.WaitlistEntries.Bulk.create(_:)",
                within: { do { Benchmark.consume(try await contract.waitlistEntries.bulk.create(entries)) } catch {} },
                { do { Benchmark.consume(try await bulk.create(entries)) } catch {} }
            )
        }
    }
#endif
