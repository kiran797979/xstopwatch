#!/bin/sh
set -e

# Root level assessment script updated to use integrated Cypress setup.

echo "Installing dependencies..."
npm install >/dev/null 2>&1

echo "Starting dev server..."
PORT=3000 npm start &
APP_PID=$!

echo "Waiting for app to be reachable at http://localhost:3000 ..."
TRIES=40
until curl -s http://localhost:3000 >/dev/null 2>&1 || [ $TRIES -eq 0 ]; do
    sleep 0.5
    TRIES=$((TRIES-1))
done

if [ $TRIES -eq 0 ]; then
    echo "App failed to start" >&2
    kill $APP_PID || true
    exit 1
fi

echo "Running Cypress tests..."
npx cypress run || STATUS=$?

echo "Stopping dev server..."
kill $APP_PID 2>/dev/null || true
wait $APP_PID 2>/dev/null || true

exit ${STATUS:-0}