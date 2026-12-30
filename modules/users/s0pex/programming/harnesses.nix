# AI agents, mostly from the llm-agents flake, plus the binary cache that serves them prebuilt
{ inputs, self, ... }:
{
  flake.nixosModules.user-s0pex.nix.settings = {
    substituters = [ "https://cache.numtide.com" ];
    trusted-public-keys = [
      "niks3.numtide.com-1:DTx8wZduET09hRmMtKdQDxNNthLQETkc/yaX7M4qK0g="
    ];
  };

  flake.homeModules.s0pex-programming =
    { pkgs, lib, ... }:
    let
      inherit (pkgs.stdenv.hostPlatform) system;
      agents = inputs.llm-agents.packages.${system};

      # Hands the OpenRouter key from the keyring to this program and everything it starts,
      # including commands the agent runs, but not to the rest of the session. Store it with:
      # secret-tool store --label="OpenRouter API key" service openrouter
      withOpenRouterKey =
        package:
        pkgs.symlinkJoin {
          inherit (package) name meta;
          paths = [ package ];
          nativeBuildInputs = [ pkgs.makeWrapper ];
          postBuild = ''
            wrapProgram $out/bin/${package.meta.mainProgram} \
              --run 'if _openrouter_key="$(${lib.getExe' pkgs.libsecret "secret-tool"} lookup service openrouter)" && [ -n "$_openrouter_key" ]; then
                export OPENROUTER_API_KEY="$_openrouter_key"
              else
                ${lib.getExe pkgs.libnotify} -u critical "${package.meta.mainProgram}" "No OpenRouter key from the keyring" </dev/null >/dev/null 2>&1 &
              fi
              unset _openrouter_key'
          '';
        };
    in
    {
      home.packages =
        (with agents; [
          orca
          self.packages.${system}.parallel-code # not in llm-agents
          codex
          claude-code
          agent-browser
        ])
        ++ map withOpenRouterKey [
          agents.opencode
          agents.opencode-desktop
        ];
    };
}
