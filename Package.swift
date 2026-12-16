// swift-tools-version:5.3
import PackageDescription

// Unlike the iOS manifest there are no separate llama/whisper binary targets: on macOS
// a versioned framework bundle nests its dependencies in its own Frameworks/ directory
// with @loader_path/Frameworks on the rpath, so they ship inside their parent
// xcframework.
let package = Package(
    name: "SwitchboardSDK",
    platforms: [
        .macOS(.v11)
    ],
    products: [
        .library(name: "SwitchboardSDK", targets: ["SwitchboardSDK"]),
        .library(name: "SwitchboardAudioEffects", targets: ["SwitchboardAudioEffects"]),
        .library(name: "SwitchboardLLM", targets: ["SwitchboardLLM"]),
        .library(name: "SwitchboardOnnx", targets: ["SwitchboardOnnx"]),
        .library(name: "SwitchboardOpenAI", targets: ["SwitchboardOpenAI"]),
        .library(name: "SwitchboardRNNoise", targets: ["SwitchboardRNNoise"]),
        .library(name: "SwitchboardSherpa", targets: ["SwitchboardSherpa"]),
        .library(name: "SwitchboardSileroVAD", targets: ["SwitchboardSileroVAD"]),
        .library(name: "SwitchboardSmartTurn", targets: ["SwitchboardSmartTurn"]),
        .library(name: "SwitchboardSuperpowered", targets: ["SwitchboardSuperpowered"]),
        .library(name: "SwitchboardWhisper", targets: ["SwitchboardWhisper"]),
    ],
    dependencies: [
    ],
    targets: [
        .binaryTarget(
            name: "SwitchboardSDK",
            url: "https://switchboard-sdk-public.s3.amazonaws.com/builds/release/3.4.0/spm/macos/SwitchboardSDK.xcframework.zip",
            checksum: "de1e26bcb887a083695bb1db3bfd7c6136007b8ff45be5e13a8ba0af86866513"
        ),
        .binaryTarget(
            name: "SwitchboardAudioEffects",
            url: "https://switchboard-sdk-public.s3.amazonaws.com/builds/release/3.4.0/spm/macos/SwitchboardAudioEffects.xcframework.zip",
            checksum: "95295b38a2b00ead9c104d3680016724d4b30ea61530c19aaa8d17319ad93f97"
        ),
        .binaryTarget(
            name: "SwitchboardLLM",
            url: "https://switchboard-sdk-public.s3.amazonaws.com/builds/release/3.4.0/spm/macos/SwitchboardLLM.xcframework.zip",
            checksum: "29506d3a9e35b60c06cfae4761a9198a79c5e5b618af1b503aaf98f88e5b1595"
        ),
        .binaryTarget(
            name: "SwitchboardOnnx",
            url: "https://switchboard-sdk-public.s3.amazonaws.com/builds/release/3.4.0/spm/macos/SwitchboardOnnx.xcframework.zip",
            checksum: "0097583aa0cc3a705e87de9ef2ae27c9fe267c9e3c59cff85cbdcf77bf2f9342"
        ),
        .binaryTarget(
            name: "SwitchboardOpenAI",
            url: "https://switchboard-sdk-public.s3.amazonaws.com/builds/release/3.4.0/spm/macos/SwitchboardOpenAI.xcframework.zip",
            checksum: "7ba995f401552f47403f64743624d71260ccf53883289ee9403d18d5be15234d"
        ),
        .binaryTarget(
            name: "SwitchboardRNNoise",
            url: "https://switchboard-sdk-public.s3.amazonaws.com/builds/release/3.4.0/spm/macos/SwitchboardRNNoise.xcframework.zip",
            checksum: "3980982512e9e03976528d814f3623761b4b80722085ca9581e63ceadd39f2c6"
        ),
        .binaryTarget(
            name: "SwitchboardSherpa",
            url: "https://switchboard-sdk-public.s3.amazonaws.com/builds/release/3.4.0/spm/macos/SwitchboardSherpa.xcframework.zip",
            checksum: "bfa1fddc1e0f17cd2372b93a76cd45002e7dafeee2ac945ccaeadd6464eb1376"
        ),
        .binaryTarget(
            name: "SwitchboardSileroVAD",
            url: "https://switchboard-sdk-public.s3.amazonaws.com/builds/release/3.4.0/spm/macos/SwitchboardSileroVAD.xcframework.zip",
            checksum: "45f6488eff7d0a23d437139d1f57517b857d4b009c3987e709843fb18781a04b"
        ),
        .binaryTarget(
            name: "SwitchboardSmartTurn",
            url: "https://switchboard-sdk-public.s3.amazonaws.com/builds/release/3.4.0/spm/macos/SwitchboardSmartTurn.xcframework.zip",
            checksum: "a3b6ef30d46e16fa5ac2f389ce45ef097b2d729144dcc778c965b76dfa0fbaef"
        ),
        .binaryTarget(
            name: "SwitchboardSuperpowered",
            url: "https://switchboard-sdk-public.s3.amazonaws.com/builds/release/3.4.0/spm/macos/SwitchboardSuperpowered.xcframework.zip",
            checksum: "7c75f254a166c76247b4266eece8d5effc9cb3d24ae2cea0ca56afcba60617f9"
        ),
        .binaryTarget(
            name: "SwitchboardWhisper",
            url: "https://switchboard-sdk-public.s3.amazonaws.com/builds/release/3.4.0/spm/macos/SwitchboardWhisper.xcframework.zip",
            checksum: "673688146e041c5f94258af32a30a89434ccea8fbc8c890882c9278fca68daaf"
        ),
    ]
)
