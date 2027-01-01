# You need dosbox installed
# You need to get dos4gw.exe file, and put it the scripts folder

set -euo pipefail

PROJECT_DIR="$(dirname "$0")/.."
export BUILD_DIR="$PROJECT_DIR/cmake-build-dos"

cmake --build "$BUILD_DIR"

export OSU_FOLDER="/tmp/osu-dos"

mkdir -p $OSU_FOLDER
cp "$BUILD_DIR/osu_dos.exe" "$OSU_FOLDER"
cp "$PROJECT_DIR/scripts/dos4gw.exe" "$OSU_FOLDER"

dosbox $OSU_FOLDER -c OSU_DOS