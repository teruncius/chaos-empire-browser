# List available recipes
[private]
default:
    @just --list

# Start the Vite dev server
[group('dev')]
run:
    npm run dev

# Run the linter and the type check
[group('quality')]
check: lint typecheck

# Lint the app
[group('quality')]
lint:
    npm run lint

# Type-check the app
[group('quality')]
typecheck:
    npx tsc -b

# Format all source files
[group('quality')]
format:
    npm run format
