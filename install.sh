#!/usr/bin/env sh

# This installer script supports Linux and macOS machines running on AArch64 or x86-64.

# Usage examples:
#   ./install.sh
#   VERSION=x.y.z ./install.sh
#   PREFIX=/usr/local/bin ./install.sh

# We wrap everything in parentheses to prevent the shell from executing only a prefix of the script
# if the download is interrupted.
(
  # Where the binary will be installed
  DESTINATION="${PREFIX:-/usr/local/bin}/mull"

  # Determine which binary to download.
  FILENAME=''
  if uname -a | grep -qi 'x86_64.*GNU/Linux'; then
    echo 'x86-64 GNU Linux detected.'
    FILENAME=mull-x86_64-unknown-linux-gnu
  elif uname -a | grep -qi 'x86_64.*Linux'; then
    echo 'x86-64 non-GNU Linux detected.'
    FILENAME=mull-x86_64-unknown-linux-musl
  elif uname -a | grep -qi 'aarch64.*GNU/Linux'; then
    echo 'AArch64 GNU Linux detected.'
    FILENAME=mull-aarch64-unknown-linux-gnu
  elif uname -a | grep -qi 'aarch64.*Linux'; then
    echo 'AArch64 non-GNU Linux detected.'
    FILENAME=mull-aarch64-unknown-linux-musl
  elif uname -a | grep -qi 'Darwin.*x86_64'; then
    echo 'x86-64 macOS detected.'
    FILENAME=mull-x86_64-apple-darwin
  elif uname -a | grep -qi 'Darwin.*arm64'; then
    echo 'AArch64 macOS detected.'
    FILENAME=mull-aarch64-apple-darwin
  fi

  # Find a temporary location for the binary.
  TEMPDIR=$(mktemp -d /tmp/mull.XXXXXXXX)

  # This is a helper function to clean up and fail.
  fail() {
    echo "$1" >&2
    rm -rf "$TEMPDIR"
    exit 1
  }

  # Fail if there is no pre-built binary for this platform.
  if [ -z "$FILENAME" ]; then
    fail 'Unfortunately, there is no pre-built binary for this platform.'
  fi

  # Compute the full file path for the binary.
  SOURCE="$TEMPDIR/$FILENAME"

  # Locate the requested release, or the latest published release by default.
  if [ -n "${VERSION:-}" ]; then
    RELEASE_URL="https://github.com/stepchowfun/mull/releases/download/v$VERSION"
  else
    RELEASE_URL='https://github.com/stepchowfun/mull/releases/latest/download'
  fi

  # Download the binary.
  curl "$RELEASE_URL/$FILENAME" -o "$SOURCE" -LSf ||
    fail 'There was an error downloading the binary.'

  # Make it executable.
  chmod a+x "$SOURCE" || fail 'There was an error setting the permissions for the binary.'

  # Install it at the requested destination.
  # shellcheck disable=SC2024
  mv -f "$SOURCE" "$DESTINATION" 2> /dev/null ||
    sudo mv -f "$SOURCE" "$DESTINATION" < /dev/tty ||
    fail "Unable to install the binary at $DESTINATION."

  # If SELinux is installed, apply the default security context to the binary.
  # shellcheck disable=SC2024
  if command -v restorecon > /dev/null 2>&1; then
    restorecon "$DESTINATION" > /dev/null 2>&1 ||
    sudo restorecon "$DESTINATION" < /dev/tty ||
    fail 'Unable to set SELinux attributes on the binary.'
  fi

  # Let the user know if the installation was successful.
  "$DESTINATION" --version || fail 'There was an error installing the binary.'

  # Find the Visual Studio Code command-line interface.
  VSCODE_COMMAND=''
  if command -v code > /dev/null 2>&1; then
    VSCODE_COMMAND=code
  elif [ -x '/Applications/Visual Studio Code.app/Contents/Resources/app/bin/code' ]; then
    VSCODE_COMMAND='/Applications/Visual Studio Code.app/Contents/Resources/app/bin/code'
  fi

  # Prefer Grok Build over Cursor because they share an extension directory.
  GROK_BUILD_COMMAND=''
  GROK_BUILD_NAME=''
  if command -v grok-build > /dev/null 2>&1; then
    GROK_BUILD_COMMAND=grok-build
    GROK_BUILD_NAME='Grok Build'
  elif [ -x '/Applications/Grok Build.app/Contents/Resources/app/bin/grok-build' ]; then
    GROK_BUILD_COMMAND='/Applications/Grok Build.app/Contents/Resources/app/bin/grok-build'
    GROK_BUILD_NAME='Grok Build'
  elif command -v cursor > /dev/null 2>&1; then
    GROK_BUILD_COMMAND=cursor
    GROK_BUILD_NAME=Cursor
  elif [ -x '/Applications/Cursor.app/Contents/Resources/app/bin/cursor' ]; then
    GROK_BUILD_COMMAND='/Applications/Cursor.app/Contents/Resources/app/bin/cursor'
    GROK_BUILD_NAME=Cursor
  fi

  # Install the extension in each editor that is available.
  if [ -n "$VSCODE_COMMAND" ] || [ -n "$GROK_BUILD_COMMAND" ]; then
    EXTENSION_SOURCE="$TEMPDIR/mull.vsix"
    curl "$RELEASE_URL/mull.vsix" -o "$EXTENSION_SOURCE" -LSf ||
      fail 'There was an error downloading the editor extension.'

    # Install the extension using the given editor command, hiding Node.js deprecation warnings
    # which are emitted by the editor rather than the extension.
    install_extension() {
      echo "Installing the Mull extension in $2..."
      if ! "$1" --install-extension "$EXTENSION_SOURCE" --force 2> "$TEMPDIR/stderr"; then
        cat "$TEMPDIR/stderr" >&2
        fail "There was an error installing the extension in $2."
      fi
      grep -v \
        -e '^(node:[0-9]*) \[DEP[0-9]*\] ' \
        -e '^(Use .* --trace-deprecation .* to show where the warning was created)$' \
        "$TEMPDIR/stderr" >&2 || true
    }

    # Install the extension in Visual Studio Code if it was found.
    if [ -n "$VSCODE_COMMAND" ]; then
      install_extension "$VSCODE_COMMAND" 'Visual Studio Code'
    fi

    # Install the extension in Grok Build or Cursor if either was found.
    if [ -n "$GROK_BUILD_COMMAND" ]; then
      install_extension "$GROK_BUILD_COMMAND" "$GROK_BUILD_NAME"
    fi
  fi

  # Remove the temporary directory.
  rm -rf "$TEMPDIR"
)
