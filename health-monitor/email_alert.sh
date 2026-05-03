#!/bin/bash
SUBJECT="$1"
TO="$2"

echo -e "Subject:$SUBJECT\n\nALERT: Issue detected in system" | sendmail "$TO"
