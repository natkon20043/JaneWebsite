{ pkgs ? import <nixpkgs> { } }:

pkgs.mkShell {
  packages = with pkgs; [
    nodejs_24 # Node.js LTS, includes npm and npx
    typescript-language-server # editor support for TypeScript
  ];

  shellHook = ''
    # Run project tools (vite, tsc, eslint) without typing npx
    export PATH="$PWD/node_modules/.bin:$PATH"

    echo "Node $(node --version), npm $(npm --version)"
  '';
}
