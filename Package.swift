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
          path: "dummy"
        ),
        .binaryTarget(
            name: "TwilioTwilsockLib",
            url: "https://github.com/twilio/twilsock-ios/releases/download/v3.0.4/twilio-twilsock-ios-3.0.4.zip",
            checksum: "3cf0cef72673b8af222b2ce514aed374e5f8fc8ac4e9ede37f97da9621090034"
        ),
        .binaryTarget(
            name: "TwilioCommonLib",
            url: "https://github.com/twilio/twilsock-ios/releases/download/v3.0.4/twilio-commonLib-ios-3.0.4.zip",
            checksum: "1a3cee1b9e9c43946372423bf33cfaf633aa3edbabe4b983225c593fb9b252bb"
        ),
        .binaryTarget(
            name: "TwilioStateMachine",
            url: "https://github.com/twilio/twilsock-ios/releases/download/v3.0.4/twilio-stateMachine-ios-3.0.4.zip",
            checksum: "43518eed0282501bc2fbeb3d07dfbb5a4fd1610e1417c0024e40b9138f6f74a6"
        )
    ]
)
