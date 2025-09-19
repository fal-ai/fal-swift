@testable import FalClient
import Nimble
import Quick

class RealtimeSpec: QuickSpec {
    override class func spec() {
        describe("Realtime error decoding") {
            it("attaches the request id to service errors") {
                let message: Payload = [
                    "type": "x-fal-error",
                    "error": "MODEL_ERROR",
                    "reason": "failed to process",
                    "request_id": "req-123"
                ]

                let error = getError(message)
                guard case let .serviceError(_, _, requestId)? = error else {
                    fail("Expected serviceError with request identifier")
                    return
                }

                expect(requestId).to(equal("req-123"))
                expect(error?.requestId).to(equal("req-123"))
            }

            it("leaves the request id unset when unavailable") {
                let message: Payload = [
                    "type": "x-fal-error",
                    "error": "MODEL_ERROR",
                    "reason": "failed to process"
                ]

                let error = getError(message)
                guard case let .serviceError(_, _, requestId)? = error else {
                    fail("Expected serviceError when decoding realtime message")
                    return
                }

                expect(requestId).to(beNil())
                expect(error?.requestId).to(beNil())
            }
        }
    }
}
