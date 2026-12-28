#!/usr/bin/env sh

#------------------------------------------------------------------------------
# @file
# Builds a Hugo project, but copies only the image files to the server.
#------------------------------------------------------------------------------

# Exit on error or undefined variables
set -eu

# Configuration
SSH_USER="ncfredir"
SSH_HOST="bobcat.mythic-beasts.com"
SSH_PORT="22"
SRC="public/images/"
DEST="~/www/blog.neilcford.uk/images/"

# Build
hugo build \
  --cleanDestinationDir \
  --gc \
  --minify

# Deploy
rsync -av "${SRC}" "${SSH_USER}@${SSH_HOST}:${DEST}"