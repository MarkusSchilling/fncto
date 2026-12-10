#!/usr/bin/env bash
# Build versioned FNCTO Pages from immutable Git tags, with a pre-release preview.
set -Eeuo pipefail

REPO_ROOT="$(git rev-parse --show-toplevel)"
cd "$REPO_ROOT"
OUT="$(realpath -m "${OUT:-public}")"
WIDOCO_JAR="$(realpath "${WIDOCO_JAR:-widoco.jar}")"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT

[[ -f "$WIDOCO_JAR" ]] || { echo "Missing WIDOCO_JAR: $WIDOCO_JAR" >&2; exit 1; }
command -v mkdocs >/dev/null || { echo 'mkdocs is not installed' >&2; exit 1; }

# Do not silently replace a stable release with an untagged main-branch build.
rm -rf "$OUT"
mkdir -p "$OUT"

build_version() {
  local src="$1" dest="$2" ontology config work
  mkdir -p "$dest"
  if [[ -f "$src/fncto.owl" ]]; then
    ontology="$src/fncto.owl"
  elif [[ "$dest" == "$OUT" && -f "$src/src/ontology/fncto-full.owl" ]]; then
    ontology="$src/src/ontology/fncto-full.owl"
    echo "NOTE: using fncto-full.owl for pre-release preview only" >&2
  else
    echo "No fncto.owl or src/ontology/fncto-full.owl in $src" >&2
    return 1
  fi
  # WIDOCO may emit into doc/ or directly into the output folder.
  work="$TMP/widoco-$RANDOM"
  mkdir -p "$work"
  java -jar "$WIDOCO_JAR" \
    -ontFile "$ontology" -outFolder "$work" \
    -uniteSections -includeAnnotationProperties -lang en-de \
    -getOntologyMetadata -noPlaceHolderText -rewriteAll -webVowl
  if [[ -d "$work/doc" ]]; then
    cp -a "$work/doc/." "$dest/"
  else
    cp -a "$work/." "$dest/"
  fi
  if [[ ! -f "$dest/index.html" && -f "$dest/index-en.html" ]]; then
    cp "$dest/index-en.html" "$dest/index.html"
  fi
  [[ -f "$dest/index.html" ]] || { echo "WIDOCO produced no index.html in $dest" >&2; return 1; }
  # Preserve the exact released OWL bytes, not the WIDOCO-transformed ontology.owl.
  cp "$ontology" "$dest/fncto.owl"
  # MkDocs is built from the same tag/checkout as the ontology.
  if [[ -f "$src/mkdocs.yaml" ]]; then
    config="$src/mkdocs.yaml"
  elif [[ -f "$src/mkdocs.yml" ]]; then
    config="$src/mkdocs.yml"
  else
    echo "No mkdocs.yaml/yml in $src" >&2
    return 1
  fi
  mkdocs build -f "$config" -d "$dest/docs" --clean
  touch "$dest/.nojekyll"
}

# Enumerate only stable SemVer release tags; sort numerically, not lexically.
mapfile -t tags < <(git tag -l | grep -E '^v[0-9]+\.[0-9]+\.[0-9]+$' | sort -V || true)
latest=''
for tag in "${tags[@]}"; do
  version="${tag#v}"
  src="$TMP/source-$version"
  mkdir -p "$src"
  git archive "$tag" | tar -x -C "$src"
  echo "Building immutable release $tag"
  build_version "$src" "$OUT/$version"
  latest="$version"
done

if [[ -n "$latest" ]]; then
  # Root represents latest *stable* release, not an untagged main revision.
  cp -a "$OUT/$latest/." "$OUT/"
  echo "Latest stable release: $latest"
else
  echo 'No stable release tags found; building an unversioned main-branch preview.'
  # Use a committed checkout, not untracked build outputs from the runner.
  preview="$TMP/main-preview"
  mkdir -p "$preview"
  git archive HEAD | tar -x -C "$preview"
  build_version "$preview" "$OUT"
fi

# Root-level CNAME, if present, is for the GitHub Pages site, not w3id routing.
[[ ! -f CNAME ]] || cp CNAME "$OUT/CNAME"
touch "$OUT/.nojekyll"
echo 'Generated Pages tree:'
find "$OUT" -maxdepth 2 -type f \( -name 'fncto.owl' -o -name 'index.html' \) | sort
