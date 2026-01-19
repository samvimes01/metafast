#!/bin/bash
set -e  # Exit on error

# Load dependencies
echo "Loading dependencies..."
rm -rf vendor node_modules .yalc
mkdir -p vendor
cd vendor
echo "created vendor directory"

# Clone and setup metarhia-build
git clone -b feat/concat_required_libs git@github.com:samvimes01/metarhia-build.git
cd metarhia-build
npm install
yalc publish
cd ../..
echo "cloned, built and yalc published metarhia-build"

# Clone and setup metautil
cd vendor
git clone -b iife_build git@github.com:samvimes01/metautil.git
cd metautil
yalc add -D metarhia-build
npm install
npm run build
yalc publish
cd ../..
echo "cloned, built and yalc published metautil"

# Clone and setup metacom
cd vendor
git clone -b feat/server_adapters git@github.com:samvimes01/metacom.git
cd metacom
yalc add -D metarhia-build
yalc add metautil
npm install
npm run build
yalc publish
cd ../..
echo "cloned, built and yalc published metacom"

yalc update
npm install
npm run build
echo "Finished loading dependencies"
