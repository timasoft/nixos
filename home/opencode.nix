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

        # Inspection
        { action = "shell"; resource = "sed -n *"; effect = "allow"; }
        { action = "shell"; resource = "printf *"; effect = "allow"; }
        { action = "shell"; resource = "jq *"; effect = "allow"; }
        { action = "shell"; resource = "strings *"; effect = "allow"; }
        { action = "shell"; resource = "od *"; effect = "allow"; }
        { action = "shell"; resource = "objdump *"; effect = "allow"; }
        { action = "shell"; resource = "comm *"; effect = "allow"; }
        { action = "shell"; resource = "readlink *"; effect = "allow"; }
        { action = "shell"; resource = "nl *"; effect = "allow"; }
        { action = "shell"; resource = "tar -t*"; effect = "allow"; }
        { action = "shell"; resource = "sleep *"; effect = "allow"; }
        { action = "shell"; resource = "true"; effect = "allow"; }

        # Git
        { action = "shell"; resource = "git status *"; effect = "allow"; }
        { action = "shell"; resource = "git diff *"; effect = "allow"; }
        { action = "shell"; resource = "git log *"; effect = "allow"; }
        { action = "shell"; resource = "git show *"; effect = "allow"; }
        { action = "shell"; resource = "git branch"; effect = "allow"; }
        { action = "shell"; resource = "git tag"; effect = "allow"; }
        { action = "shell"; resource = "git remote"; effect = "allow"; }
        { action = "shell"; resource = "git stash list *"; effect = "allow"; }
        { action = "shell"; resource = "git reflog"; effect = "allow"; }
        { action = "shell"; resource = "git reflog show *"; effect = "allow"; }
        { action = "shell"; resource = "git reflog exists *"; effect = "allow"; }
        { action = "shell"; resource = "git branch -a"; effect = "allow"; }
        { action = "shell"; resource = "git branch -r"; effect = "allow"; }
        { action = "shell"; resource = "git branch --show-current *"; effect = "allow"; }
        { action = "shell"; resource = "git ls-files *"; effect = "allow"; }
        { action = "shell"; resource = "git remote -v"; effect = "allow"; }
        { action = "shell"; resource = "git --no-pager diff *"; effect = "allow"; }
        { action = "shell"; resource = "git --no-pager show *"; effect = "allow"; }
        { action = "shell"; resource = "git -C * log *"; effect = "allow"; }
        { action = "shell"; resource = "git -C * status *"; effect = "allow"; }
        { action = "shell"; resource = "git -C * diff *"; effect = "allow"; }
        { action = "shell"; resource = "git -C * show *"; effect = "allow"; }
        { action = "shell"; resource = "git -C * shortlog *"; effect = "allow"; }
        { action = "shell"; resource = "git -C * rev-list *"; effect = "allow"; }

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

        # Nix
        { action = "shell"; resource = "nix eval *"; effect = "allow"; }
        { action = "shell"; resource = "nix search *"; effect = "allow"; }
        { action = "shell"; resource = "nix --version"; effect = "allow"; }
        { action = "shell"; resource = "nix build *"; effect = "allow"; }
        { action = "shell"; resource = "nix flake show *"; effect = "allow"; }
        { action = "shell"; resource = "nix flake metadata *"; effect = "allow"; }
        { action = "shell"; resource = "nix flake check *"; effect = "allow"; }
        { action = "shell"; resource = "nix derivation show *"; effect = "allow"; }
        { action = "shell"; resource = "nix path-info *"; effect = "allow"; }
        { action = "shell"; resource = "nix why-depends *"; effect = "allow"; }
        { action = "shell"; resource = "nix flake update *"; effect = "allow"; }
        { action = "shell"; resource = "nix flake lock *"; effect = "allow"; }

        # Network
        { action = "shell"; resource = "ping *"; effect = "allow"; }
        { action = "shell"; resource = "nslookup *"; effect = "allow"; }
        { action = "shell"; resource = "dig *"; effect = "allow"; }
        { action = "shell"; resource = "ss *"; effect = "allow"; }
        { action = "shell"; resource = "ip addr"; effect = "allow"; }
        { action = "shell"; resource = "ip route show"; effect = "allow"; }

        { action = "external_directory"; resource = "*"; effect = "ask"; }

        # Deny: system mutation / destructive
        { action = "shell"; resource = "find *"; effect = "deny"; }
        { action = "shell"; resource = "sudo *"; effect = "deny"; }
        { action = "shell"; resource = "nh os switch *"; effect = "deny"; }
        { action = "shell"; resource = "nh os boot *"; effect = "deny"; }
        { action = "shell"; resource = "nh os test *"; effect = "deny"; }
        { action = "shell"; resource = "nh os rollback *"; effect = "deny"; }
        { action = "shell"; resource = "nh home switch *"; effect = "deny"; }
        { action = "shell"; resource = "nh clean *"; effect = "deny"; }
        { action = "shell"; resource = "nixos-rebuild switch *"; effect = "deny"; }
        { action = "shell"; resource = "nixos-rebuild boot *"; effect = "deny"; }
        { action = "shell"; resource = "nixos-rebuild test *"; effect = "deny"; }
        { action = "shell"; resource = "home-manager switch *"; effect = "deny"; }
        { action = "shell"; resource = "home-manager remove-generations *"; effect = "deny"; }
        { action = "shell"; resource = "nix-collect-garbage *"; effect = "deny"; }
        { action = "shell"; resource = "reboot *"; effect = "deny"; }
        { action = "shell"; resource = "poweroff *"; effect = "deny"; }
        { action = "shell"; resource = "shutdown *"; effect = "deny"; }
        { action = "shell"; resource = "suspend *"; effect = "deny"; }
        { action = "shell"; resource = "hibernate *"; effect = "deny"; }

        # Git mutations
        { action = "shell"; resource = "git add *"; effect = "deny"; }
        { action = "shell"; resource = "git commit *"; effect = "deny"; }
        { action = "shell"; resource = "git push *"; effect = "deny"; }
        { action = "shell"; resource = "git pull *"; effect = "deny"; }
        { action = "shell"; resource = "git reset *"; effect = "deny"; }
        { action = "shell"; resource = "git checkout *"; effect = "deny"; }
        { action = "shell"; resource = "git switch *"; effect = "deny"; }
        { action = "shell"; resource = "git restore *"; effect = "deny"; }
        { action = "shell"; resource = "git merge *"; effect = "deny"; }
        { action = "shell"; resource = "git rebase *"; effect = "deny"; }
        { action = "shell"; resource = "git cherry-pick *"; effect = "deny"; }
        { action = "shell"; resource = "git revert *"; effect = "deny"; }
        { action = "shell"; resource = "git clean *"; effect = "deny"; }
        { action = "shell"; resource = "git rm *"; effect = "deny"; }
        { action = "shell"; resource = "git mv *"; effect = "deny"; }
        { action = "shell"; resource = "git am *"; effect = "deny"; }
        { action = "shell"; resource = "git apply *"; effect = "deny"; }
        { action = "shell"; resource = "git filter-branch *"; effect = "deny"; }
        { action = "shell"; resource = "git filter-repo *"; effect = "deny"; }
        { action = "shell"; resource = "git gc *"; effect = "deny"; }
        { action = "shell"; resource = "git prune *"; effect = "deny"; }
        { action = "shell"; resource = "git repack *"; effect = "deny"; }
        { action = "shell"; resource = "git pack-refs *"; effect = "deny"; }
        { action = "shell"; resource = "git maintenance *"; effect = "deny"; }
        { action = "shell"; resource = "git update-ref *"; effect = "deny"; }
        { action = "shell"; resource = "git symbolic-ref *"; effect = "deny"; }
        { action = "shell"; resource = "git replace *"; effect = "deny"; }
        { action = "shell"; resource = "git config *"; effect = "deny"; }

        # Git stash
        { action = "shell"; resource = "git stash"; effect = "deny"; }
        { action = "shell"; resource = "git stash push *"; effect = "deny"; }
        { action = "shell"; resource = "git stash pop *"; effect = "deny"; }
        { action = "shell"; resource = "git stash apply *"; effect = "deny"; }
        { action = "shell"; resource = "git stash drop *"; effect = "deny"; }
        { action = "shell"; resource = "git stash clear *"; effect = "deny"; }
        { action = "shell"; resource = "git stash save *"; effect = "deny"; }
        { action = "shell"; resource = "git stash create *"; effect = "deny"; }
        { action = "shell"; resource = "git stash store *"; effect = "deny"; }

        # Git branch mutations
        { action = "shell"; resource = "git branch -d *"; effect = "deny"; }
        { action = "shell"; resource = "git branch -D *"; effect = "deny"; }
        { action = "shell"; resource = "git branch --delete *"; effect = "deny"; }
        { action = "shell"; resource = "git branch -m *"; effect = "deny"; }
        { action = "shell"; resource = "git branch -M *"; effect = "deny"; }
        { action = "shell"; resource = "git branch --move *"; effect = "deny"; }
        { action = "shell"; resource = "git branch -c *"; effect = "deny"; }
        { action = "shell"; resource = "git branch -C *"; effect = "deny"; }
        { action = "shell"; resource = "git branch --copy *"; effect = "deny"; }
        { action = "shell"; resource = "git branch -f *"; effect = "deny"; }
        { action = "shell"; resource = "git branch --force *"; effect = "deny"; }
        { action = "shell"; resource = "git branch -u *"; effect = "deny"; }
        { action = "shell"; resource = "git branch --set-upstream-to *"; effect = "deny"; }
        { action = "shell"; resource = "git branch --unset-upstream *"; effect = "deny"; }
        { action = "shell"; resource = "git branch --edit-description *"; effect = "deny"; }

        # Git tag mutations
        { action = "shell"; resource = "git tag ?*"; effect = "deny"; }

        # Git remote mutations
        { action = "shell"; resource = "git remote add *"; effect = "deny"; }
        { action = "shell"; resource = "git remote remove *"; effect = "deny"; }
        { action = "shell"; resource = "git remote rename *"; effect = "deny"; }
        { action = "shell"; resource = "git remote set-url *"; effect = "deny"; }
        { action = "shell"; resource = "git remote set-head *"; effect = "deny"; }
        { action = "shell"; resource = "git remote set-branches *"; effect = "deny"; }
        { action = "shell"; resource = "git remote prune *"; effect = "deny"; }
        { action = "shell"; resource = "git remote update *"; effect = "deny"; }

        # Git reflog mutations
        { action = "shell"; resource = "git reflog expire *"; effect = "deny"; }
        { action = "shell"; resource = "git reflog delete *"; effect = "deny"; }

        # Git worktree mutations
        { action = "shell"; resource = "git worktree add *"; effect = "deny"; }
        { action = "shell"; resource = "git worktree remove *"; effect = "deny"; }
        { action = "shell"; resource = "git worktree move *"; effect = "deny"; }
        { action = "shell"; resource = "git worktree prune *"; effect = "deny"; }

        # Git submodule mutations
        { action = "shell"; resource = "git submodule add *"; effect = "deny"; }
        { action = "shell"; resource = "git submodule update *"; effect = "deny"; }
        { action = "shell"; resource = "git submodule init *"; effect = "deny"; }
        { action = "shell"; resource = "git submodule deinit *"; effect = "deny"; }

        # Git notes mutations
        { action = "shell"; resource = "git notes add *"; effect = "deny"; }
        { action = "shell"; resource = "git notes append *"; effect = "deny"; }
        { action = "shell"; resource = "git notes remove *"; effect = "deny"; }
        { action = "shell"; resource = "git notes edit *"; effect = "deny"; }

        # Git mutations via `git -C <path>`
        { action = "shell"; resource = "git -C * add *"; effect = "deny"; }
        { action = "shell"; resource = "git -C * commit *"; effect = "deny"; }
        { action = "shell"; resource = "git -C * push *"; effect = "deny"; }
        { action = "shell"; resource = "git -C * pull *"; effect = "deny"; }
        { action = "shell"; resource = "git -C * reset *"; effect = "deny"; }
        { action = "shell"; resource = "git -C * checkout *"; effect = "deny"; }
        { action = "shell"; resource = "git -C * switch *"; effect = "deny"; }
        { action = "shell"; resource = "git -C * restore *"; effect = "deny"; }
        { action = "shell"; resource = "git -C * merge *"; effect = "deny"; }
        { action = "shell"; resource = "git -C * rebase *"; effect = "deny"; }
        { action = "shell"; resource = "git -C * cherry-pick *"; effect = "deny"; }
        { action = "shell"; resource = "git -C * revert *"; effect = "deny"; }
        { action = "shell"; resource = "git -C * clean *"; effect = "deny"; }
        { action = "shell"; resource = "git -C * rm *"; effect = "deny"; }
        { action = "shell"; resource = "git -C * mv *"; effect = "deny"; }
        { action = "shell"; resource = "git -C * am *"; effect = "deny"; }
        { action = "shell"; resource = "git -C * apply *"; effect = "deny"; }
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
