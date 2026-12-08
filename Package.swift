// swift-tools-version:5.5
import PackageDescription

let package = Package(
    name: "TwilioTwilsockLib",
    platforms: [
        .iOS(.v13)
    ],
    products: [
        .library(
            name: "TwilioTwilsockLib",
            targets: ["TwilioTwilsockLibTarget"]),
    ],
    targets: [
        .target(
          name: "TwilioTwilsockLibTarget",
          dependencies: [
              .target(name: "TwilioTwilsockLib"),
              .target(name: "TwilioCommonLib"),
              .target(name: "TwilioStateMachine") 
          ],
          path: "Dummy"
        ),
        .binaryTarget(
            name: "TwilioTwilsockLib",
            url: "https://github.com/twilio/twilsock-ios/releases/download/v3.0.3/twilio-twilsock-ios-3.0.3.zip",
            checksum: "f306789c61a8252d22c5c9b413c653bf49c85d6541c53c54679dc88298d2b076"
        ),
        .binaryTarget(
            name: "TwilioCommonLib",
            url: "https://github.com/twilio/twilsock-ios/releases/download/v3.0.3/twilio-commonLib-ios-3.0.3.zip",
            checksum: "7badc7b2a122e8d8bd25d0c9d2bc0a2347239285d67731e407ed365770843695"
        ),
        .binaryTarget(
            name: "TwilioStateMachine",
            url: "https://github.com/twilio/twilsock-ios/releases/download/v3.0.3/twilio-stateMachine-ios-3.0.3.zip",
            checksum: "776bc76281ce55047f20c4b6753857d4bc8c6d479f8f72db4159e9643ff6bf48"
        )
    ]
)
