#!/bin/bash

LEVEL=$1

if [ -z "$LEVEL" ]; then
  echo "Usage: ./bump_version.sh major|minor|patch|prepatch"
  exit 1;
fi

if output=$(git status --porcelain) && [ ! -z "$output" ]; then
  # Uncommitted changes
  echo "Unable to bump version. Git working directory is not clean."
  exit 1
fi

LATEST_TAG=$(git tag --merged HEAD --list '[0-9]*' --sort=-v:refname | head -n 1)
NPM_UPDATE=0
HOST_UPDATE=0
PIPELINE_UPDATE=0
BLOBTOOLS_UPDATE=0

if [[ "$LEVEL" == *major ]] || [[ "$LEVEL" == *minor ]]; then
  NPM_UPDATE=1
  HOST_UPDATE=1
  PIPELINE_UPDATE=1
  BLOBTOOLS_UPDATE=1
else
  if [ "$NPM_UPDATE" == 0 ]; then
    git diff --exit-code -s ${LATEST_TAG}..HEAD src/api
    NPM_UPDATE=$?
  fi
  if [ "$NPM_UPDATE" == 0 ]; then
    git diff --exit-code -s ${LATEST_TAG}..HEAD src/viewer
    NPM_UPDATE=$?
  fi
  if [ "$NPM_UPDATE" == 0 ]; then
    git diff --exit-code -s ${LATEST_TAG}..HEAD src/packaged-viewer
    NPM_UPDATE=$?
  fi

  if [ "$HOST_UPDATE" == 0 ]; then
    git diff --exit-code -s ${LATEST_TAG}..HEAD src/blobtoolkit-host
    HOST_UPDATE=$?
    if [ "$HOST_UPDATE" == 1 ]; then
      BLOBTOOLS_UPDATE=1
    fi
  fi

  if [ "$PIPELINE_UPDATE" == 0 ]; then
    git diff --exit-code -s ${LATEST_TAG}..HEAD src/blobtoolkit-pipeline
    PIPELINE_UPDATE=$?
    if [ "$PIPELINE_UPDATE" == 1 ]; then
      BLOBTOOLS_UPDATE=1
    fi
  fi

  if [ "$BLOBTOOLS_UPDATE" == 0 ]; then
    git diff --exit-code -s ${LATEST_TAG}..HEAD src/btk
    BLOBTOOLS_UPDATE=$?
  fi

  if [ "$BLOBTOOLS_UPDATE" == 0 ]; then
    git diff --exit-code -s ${LATEST_TAG}..HEAD src/blobtools
    BLOBTOOLS_UPDATE=$?
  fi

  if [ "$BLOBTOOLS_UPDATE" == 0 ]; then
    git diff --exit-code -s ${LATEST_TAG}..HEAD src/docker
    BLOBTOOLS_UPDATE=$?
  fi
  
  if [ "$BLOBTOOLS_UPDATE" == 0 ]; then
    LEVEL="-preid rc pre$LEVEL"
  fi
fi

if [ "$BLOBTOOLS_UPDATE" == 1 ]; then
  bump2version --allow-dirty --config-file .prebumpversion.cfg $LEVEL
  VERSION=$(grep current_version .prebumpversion.cfg | head -n 1 | cut -d' ' -f 3)
  if [ "$HOST_UPDATE" == 1 ]; then
    HOST_TAG=$(grep current_version .hostbumpversion.cfg | head -n 1 | cut -d' ' -f 3)
    bump2version --allow-dirty --config-file .hostbumpversion.cfg $LEVEL
    sed -i ".bak" 's/blobtoolkit-host=='$HOST_TAG'/blobtoolkit-host=='$VERSION'/' setup.py
    rm setup.py.bak
    sed -i ".bak" 's/blobtoolkit-host v'$HOST_TAG'/blobtoolkit-host v'$VERSION'/' src/blobtoolkit-host/src/lib/version.py
    rm src/blobtoolkit-host/src/lib/version.py.bak
  fi
  if [ "$PIPELINE_UPDATE" == 1 ]; then
    PIPELINE_TAG=$(grep current_version .pipelinebumpversion.cfg | head -n 1 | cut -d' ' -f 3)
    bump2version --allow-dirty --config-file .pipelinebumpversion.cfg $LEVEL
    sed -i ".bak" 's/blobtoolkit-pipeline=='$PIPELINE_TAG'/blobtoolkit-pipeline=='$VERSION'/' setup.py
    rm setup.py.bak
    sed -i ".bak" 's/blobtoolkit-pipeline v'$PIPELINE_TAG'/blobtoolkit-pipeline v'$VERSION'/' src/blobtoolkit-pipeline/src/lib/version.py
    rm src/blobtoolkit-pipeline/src/lib/version.py.bak
  fi
  ./bump_full_version.sh $LEVEL $VERSION $NPM_UPDATE
elif [ "$NPM_UPDATE" == 1 ]; then
  ./bump_npm_version.sh $LEVEL
fi

# Record the component versions in the repo so the release workflow can read them
# rather than re-deriving them. Committed on the bump commit, then tagged once.
if [ "$BLOBTOOLS_UPDATE" == 1 ] || [ "$NPM_UPDATE" == 1 ]; then
  API_VERSION=$(grep '"version":' src/api/package.json | head -n 1 | cut -d'"' -f 4)
  UI_VERSION=$(grep '"version":' src/viewer/package.json | head -n 1 | cut -d'"' -f 4)
  HOST_VERSION=$(grep current_version .hostbumpversion.cfg | head -n 1 | cut -d' ' -f 3)
  PIPELINE_VERSION=$(grep current_version .pipelinebumpversion.cfg | head -n 1 | cut -d' ' -f 3)
  BLOBTOOLS_VERSION=$(grep current_version .prebumpversion.cfg | head -n 1 | cut -d' ' -f 3)
  if [ "$BLOBTOOLS_UPDATE" == 1 ]; then
    RELEASE_VERSION=$BLOBTOOLS_VERSION
  else
    RELEASE_VERSION=$UI_VERSION
  fi
  cat > release-versions.json <<EOF
{
  "release": "${RELEASE_VERSION}",
  "api": "${API_VERSION}",
  "ui": "${UI_VERSION}",
  "host": "${HOST_VERSION}",
  "pipeline": "${PIPELINE_VERSION}",
  "blobtools": "${BLOBTOOLS_VERSION}"
}
EOF
  git add release-versions.json
  git commit --amend --no-edit
  git tag -a "$RELEASE_VERSION" -m "Release ${RELEASE_VERSION}"
fi



