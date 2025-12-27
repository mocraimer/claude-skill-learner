#!/bin/bash
# Auto-capture session diary before context compaction
# This hook runs before Claude compacts conversation history

claude -p "Run /diary to capture this session before compaction. Be concise."
