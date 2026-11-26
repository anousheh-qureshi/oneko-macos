#!/bin/bash
set -e
echo "Compiling oneko..."
swiftc -O oneko.swift -o oneko
echo "Done! Run with ./oneko &"
