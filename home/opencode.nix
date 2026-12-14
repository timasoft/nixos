{ config, pkgs, unstable, ... }:

{
  programs.opencode = {
    enable = true;
    package = unstable.opencode;

    settings = {
      model = "rustingstrata/qwen4-35b-a3b";

      permissions = [
        { action = "*"; resource = "*"; effect = "allow"; }
        { action = "shell"; resource = "*"; effect = "ask"; }

        # File search and navigation
        { action = "shell"; resource = "fd *"; effect = "allow"; }
        { action = "shell"; resource = "rg *"; effect = "allow"; }
        { action = "shell"; resource = "grep *"; effect = "allow"; }
        { action = "shell"; resource = "ls *"; effect = "allow"; }
        { action = "shell"; resource = "tree *"; effect = "allow"; }
        { action = "shell"; resource = "pwd"; effect = "allow"; }
        { action = "shell"; resource = "file *"; effect = "allow"; }
        { action = "shell"; resource = "stat *"; effect = "allow"; }
        { action = "shell"; resource = "which *"; effect = "allow"; }
        { action = "shell"; resource = "whereis *"; effect = "allow"; }

        # Text processing
        { action = "shell"; resource = "cat *"; effect = "allow"; }
        { action = "shell"; resource = "head *"; effect = "allow"; }
        { action = "shell"; resource = "tail *"; effect = "allow"; }
        { action = "shell"; resource = "sort *"; effect = "allow"; }
        { action = "shell"; resource = "uniq *"; effect = "allow"; }
        { action = "shell"; resource = "wc *"; effect = "allow"; }
        { action = "shell"; resource = "cut *"; effect = "allow"; }
        { action = "shell"; resource = "tr *"; effect = "allow"; }
        { action = "shell"; resource = "awk *"; effect = "allow"; }
        { action = "shell"; resource = "echo *"; effect = "allow"; }

        # Git
        { action = "shell"; resource = "git status *"; effect = "allow"; }
        { action = "shell"; resource = "git diff *"; effect = "allow"; }
        { action = "shell"; resource = "git log *"; effect = "allow"; }
        { action = "shell"; resource = "git show *"; effect = "allow"; }
        { action = "shell"; resource = "git branch"; effect = "allow"; }
        { action = "shell"; resource = "git tag"; effect = "allow"; }
        { action = "shell"; resource = "git remote"; effect = "allow"; }
        { action = "shell"; resource = "git stash list *"; effect = "allow"; }
        { action = "shell"; resource = "git reflog *"; effect = "allow"; }

        # System info
        { action = "shell"; resource = "whoami"; effect = "allow"; }
        { action = "shell"; resource = "date *"; effect = "allow"; }
        { action = "shell"; resource = "uname *"; effect = "allow"; }
        { action = "shell"; resource = "uptime"; effect = "allow"; }
        { action = "shell"; resource = "free *"; effect = "allow"; }
        { action = "shell"; resource = "df *"; effect = "allow"; }
        { action = "shell"; resource = "du *"; effect = "allow"; }
        { action = "shell"; resource = "ps *"; effect = "allow"; }
        { action = "shell"; resource = "pgrep *"; effect = "allow"; }
        { action = "shell"; resource = "env"; effect = "allow"; }
        { action = "shell"; resource = "printenv *"; effect = "allow"; }

        # Cargo
        { action = "shell"; resource = "cargo check *"; effect = "allow"; }
        { action = "shell"; resource = "cargo clippy *"; effect = "allow"; }
        { action = "shell"; resource = "cargo fmt *"; effect = "allow"; }
        { action = "shell"; resource = "cargo test *"; effect = "allow"; }
        { action = "shell"; resource = "cargo build *"; effect = "allow"; }
        { action = "shell"; resource = "cargo tree *"; effect = "allow"; }
        { action = "shell"; resource = "cargo metadata *"; effect = "allow"; }

        # Network
        { action = "shell"; resource = "ping *"; effect = "allow"; }
        { action = "shell"; resource = "nslookup *"; effect = "allow"; }
        { action = "shell"; resource = "dig *"; effect = "allow"; }
        { action = "shell"; resource = "ss *"; effect = "allow"; }
        { action = "shell"; resource = "ip addr"; effect = "allow"; }
        { action = "shell"; resource = "ip route show"; effect = "allow"; }

        { action = "external_directory"; resource = "*"; effect = "ask"; }
      ];

      providers = {
        rustingstrata = {
          name = "RustingStrata (local)";
          package = "@opencode/ai/providers/openai-compatible";
          settings = {
            baseURL = "http://127.0.0.1:8080/v1";
            apiKey = "rustingstrata-local";
          };
          models = {
            qwen4-35b-a3b = {
              modelID = "Qwen4-35B-A3B-UD-IQ4_NL";
              name = "Qwen4-35B-A3B (local)";
              capabilities = {
                tools = true;
                input = [ "text" "image" ];
                output = [ "text" ];
                reasoning = {
                  supported = true;
                  toggle = true;
                  effort = [ "low" "high" "xhigh" ];
                };
              };
              limit = {
                context = 131072;
                output = 65536;
              };
            };
          };
        };
      };
    };

    context = ./opencode/AGENTS.md;
  };
}
