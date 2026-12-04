#!/usr/bin/env bash

set -ex

node build/dictation-runtime/produce.ts --vscode-platform="${VSCODE_PLATFORM}" --arch="${VSCODE_ARCH}"

if [[ "${FOSS_BUILD}" == "no" ]]; then
  node build/agent-sdk/produce.ts --vscode-platform="${VSCODE_PLATFORM}" --arch="${VSCODE_ARCH}"

  rm -rf .build/extensions/copilot

  mkdir .build/tmp-copilot

  cd extensions/copilot
  npx vsce package -o copilot-chat.vsix
  mv copilot-chat.vsix ../../.build/tmp-copilot

  cd ../../.build/tmp-copilot
  unzip copilot-chat.vsix
  mv extension ../extensions/copilot
  cd ../..
fi

# generate Group Policy definitions
npm run copy-policy-dto --prefix build
node build/lib/policies/policyGenerator.ts build/lib/policies/policyData.jsonc "${VSCODE_PLATFORM}"

npm run gulp "vscode-${VSCODE_PLATFORM}-${VSCODE_ARCH}-min-packing"
