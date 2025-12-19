#!/bin/bash

rm -R pages

git worktree remove ./pages

git worktree add ./pages pages

../uxn/bin/uxncli bin/oscean.rom

mv site pages/site

cp robots.txt ./pages/robots.txt

cp .domains ./pages/.domains

cp -r links ./pages/links

cp -r media ./pages/media

git --git-dir ./.git/worktrees/pages --work-tree ./pages add .

git --git-dir ./.git/worktrees/pages --work-tree ./pages commit --file - < version.md

git --git-dir ./.git/worktrees/pages --work-tree ./pages push origin pages

git worktree prune
