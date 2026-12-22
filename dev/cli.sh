export CARGO_NET_GIT_FETCH_WITH_CLI="true"
export VSCODE_CLI_APP_NAME="vscodium-ai"
export VSCODE_CLI_BINARY_NAME="codium-ai-server-insiders"
export VSCODE_CLI_DOWNLOAD_URL="https://github.com/VSCodium/vscodium-ai-insiders/releases"
export VSCODE_CLI_QUALITY="insider"
export VSCODE_CLI_UPDATE_URL="https://raw.githubusercontent.com/VSCodium/versions-ai/refs/heads/master"

cargo build --release --target aarch64-apple-darwin --bin=code

cp target/aarch64-apple-darwin/release/code "../../VSCode-darwin-arm64/VSCodium AI - Insiders.app/Contents/Resources/app/bin/codium-ai-tunnel-insiders"

"../../VSCode-darwin-arm64/VSCodium AI - Insiders.app/Contents/Resources/app/bin/codium-ai-insiders" serve-web
