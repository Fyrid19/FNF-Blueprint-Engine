@echo off
haxelib remove lime
git clone https://github.com/FunkinCrew/lime.git .haxelib/lime/git
git checkout 113019ba93f8baddfe3a00dfe36de8e220b13e87
cd .haxelib/lime/git
git submodule sync --recursive
git submodule update --init --recursive
cd ../../..
haxelib dev lime .haxelib/lime/git
haxelib run lime rebuild cpp -release