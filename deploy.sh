#!/bin/bash

rm -R pages

git worktree remove ./pages

git worktree add ./pages pages

rm -rf ./tmp/

../uxn/bin/uxncli bin/oscean.rom

rm -rf pages/site

mv site pages/site

cp robots.txt ./pages/robots.txt

cp .domains ./pages/.domains

rm -rf ./pages/links

cp -r links ./pages/links

rm -rf ./pages/media

cp -r media ./pages/media

git --git-dir ./.git/worktrees/pages --work-tree ./pages add .

git --git-dir ./.git/worktrees/pages --work-tree ./pages commit --file - < version.md

git --git-dir ./.git/worktrees/pages --work-tree ./pages push origin pages

git worktree prune
