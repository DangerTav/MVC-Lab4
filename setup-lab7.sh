#!/usr/bin/env bash
set -Eeuo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_DIR="$REPO_DIR/MvcMovie"

if [[ ! -f "$PROJECT_DIR/MvcMovie.csproj" ]]; then
  echo "ERROR: Run this script from the MVC-Lab4 repository root."
  exit 1
fi

if ! command -v dotnet >/dev/null 2>&1; then
  echo "ERROR: The .NET SDK is not available in this Codespace."
  exit 1
fi

# Lab 6 uses the .NET 10 EF Core and MVC scaffolding global tools.
for tool in dotnet-ef dotnet-aspnet-codegenerator; do
  if dotnet tool list --global | grep -q "$tool"; then
    dotnet tool update --global "$tool" --version "10.0.*"
  else
    dotnet tool install --global "$tool" --version "10.0.*"
  fi
done

# Add the global tool path for this run and future interactive shells.
if [[ -f "$HOME/.bashrc" ]] && ! grep -Fq 'export PATH="$HOME/.dotnet/tools:$PATH"' "$HOME/.bashrc"; then
  printf '\n# .NET global tools for MVC Labs\nexport PATH="$HOME/.dotnet/tools:$PATH"\n' >> "$HOME/.bashrc"
fi
export PATH="$HOME/.dotnet/tools:$PATH"

cd "$PROJECT_DIR"
dotnet restore
dotnet build

if ! dotnet ef migrations list | grep -q "InitialCreate"; then
  dotnet ef migrations add InitialCreate
fi

dotnet ef database update

echo "Setup completed. Run:"
echo "cd MvcMovie"
echo "dotnet run --no-launch-profile --urls http://0.0.0.0:5000"
