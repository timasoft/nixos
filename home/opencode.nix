{
  unstable,
  lib,
  ...
}:

let
  s = import /home/tima/secrets/opencode.nix;

  # Helpers: build a full shell permission rule from just the resource pattern.
  allow = resource: {
    action = "shell";
    resource = resource;
    effect = "allow";
  };
  deny = resource: {
    action = "shell";
    resource = resource;
    effect = "deny";
  };

  gitMutating = [
    "add"
    "am"
    "apply"
    "checkout"
    "cherry-pick"
    "clean"
    "commit"
    "config"
    "filter-branch"
    "filter-repo"
    "gc"
    "maintenance"
    "merge"
    "mv"
    "pack-refs"
    "prune"
    "pull"
    "push"
    "rebase"
    "repack"
    "replace"
    "reset"
    "restore"
    "revert"
    "rm"
    "switch"
    "symbolic-ref"
    "update-ref"
  ];

  # Prefixes that can precede a subcommand and slip past `git <subcommand>`-
  # anchored rules. "" is the bare form; "-C *" covers `git -C <path>`.
  gitPrefixes = [
    ""
    "-C *"
    "--no-pager"
    "-c *"
    "--git-dir=*"
    "--work-tree=*"
    "--bare"
    "-p"
    "--paginate"
    "--namespace=*"
  ];
  # One deny rule per (prefix, subcommand) pair, e.g. "git -C * commit *".
  gitMutationDenies = builtins.concatMap (
    prefix: map (cmd: deny "git ${if prefix == "" then "" else prefix + " "}${cmd} *") gitMutating
  ) gitPrefixes;
in
{
  programs.opencode = {
    enable = true;
    package = unstable.opencode;

    web = {
      enable = true;
      extraArgs = [ "--service" ];
    };

    settings = {
      model = "rustingstrata/qwen4-35b-a3b";

      permissions = [
        {
          action = "*";
          resource = "*";
          effect = "allow";
        }
        {
          action = "shell";
          resource = "*";
          effect = "ask";
        }

        # File search and navigation
        (allow "fd *")
        (allow "rg *")
        (allow "grep *")
        (allow "ls *")
        (allow "tree *")
        (allow "pwd")
        (allow "file *")
        (allow "stat *")
        (allow "which *")
        (allow "whereis *")

        # Text processing
        (allow "cat *")
        (allow "head *")
        (allow "tail *")
        (allow "sort *")
        (allow "uniq *")
        (allow "wc *")
        (allow "cut *")
        (allow "tr *")
        (allow "awk *")
        (allow "echo *")

        # Inspection
        (allow "sed -n *")
        (allow "printf *")
        (allow "jq *")
        (allow "strings *")
        (allow "od *")
        (allow "objdump *")
        (allow "pkg-config *")
        (allow "comm *")
        (allow "readlink *")
        (allow "nl *")
        (allow "tar -t*")
        (allow "sleep *")
        (allow "true")

        # Git
        (allow "git status *")
        (allow "git diff *")
        (allow "git log *")
        (allow "git show *")
        (allow "git branch")
        (allow "git tag")
        (allow "git remote")
        (allow "git stash list *")
        (allow "git reflog")
        (allow "git reflog show *")
        (allow "git reflog exists *")
        (allow "git branch -a")
        (allow "git branch -r")
        (allow "git branch --show-current *")
        (allow "git ls-files *")
        (allow "git remote -v")
        (allow "git --no-pager diff *")
        (allow "git --no-pager show *")
        (allow "git -C * log *")
        (allow "git -C * status *")
        (allow "git -C * diff *")
        (allow "git -C * show *")
        (allow "git -C * shortlog *")
        (allow "git -C * rev-list *")

        # GitHub CLI
        (allow "gh pr list *")
        (allow "gh pr view *")
        (allow "gh pr diff *")
        (allow "gh pr checks *")
        (allow "gh pr status")
        (allow "gh issue list *")
        (allow "gh issue view *")
        (allow "gh repo view *")
        (allow "gh repo list *")
        (allow "gh search *")
        (allow "gh release list *")
        (allow "gh run list *")
        (allow "gh run view *")
        (allow "gh workflow list *")
        (allow "gh label list *")
        (allow "gh auth status")
        (allow "gh status")

        # System info
        (allow "whoami")
        (allow "date *")
        (allow "uname *")
        (allow "uptime")
        (allow "free *")
        (allow "df *")
        (allow "du *")
        (allow "ps *")
        (allow "pgrep *")
        (allow "env")
        (allow "printenv *")

        # Cargo
        (allow "cargo check *")
        (allow "cargo clippy *")
        (allow "cargo fmt *")
        (allow "rustfmt *")
        (allow "cargo test *")
        (allow "cargo build *")
        (allow "cargo tree *")
        (allow "cargo metadata *")
        (allow "rustc *")
        (allow "cargo --version")

        # Nix
        (allow "nix eval *")
        (allow "nix search *")
        (allow "nix --version")
        (allow "nix build *")
        (allow "nix flake show *")
        (allow "nix flake metadata *")
        (allow "nix flake check *")
        (allow "nix derivation show *")
        (allow "nix path-info *")
        (allow "nix why-depends *")
        (allow "nix flake update *")
        (allow "nix flake lock *")

        # Network
        (allow "ping *")
        (allow "nslookup *")
        (allow "dig *")
        (allow "ss *")
        (allow "ip addr")
        (allow "ip route show")

        {
          action = "external_directory";
          resource = "*";
          effect = "ask";
        }

        # Deny: system mutation / destructive
        (deny "find *")
        (deny "sudo *")
        (deny "nh os switch *")
        (deny "nh os boot *")
        (deny "nh os test *")
        (deny "nh os build *")
        (deny "nh os rollback *")
        (deny "nh home switch *")
        (deny "nh home build *")
        (deny "nh clean *")
        (deny "nixos-rebuild switch *")
        (deny "nixos-rebuild boot *")
        (deny "nixos-rebuild test *")
        (deny "home-manager switch *")
        (deny "home-manager remove-generations *")
        (deny "nix-collect-garbage *")
        (deny "nix profile *")
        (deny "nix-env *")
        (deny "reboot *")
        (deny "poweroff *")
        (deny "shutdown *")
        (deny "suspend *")
        (deny "hibernate *")

        # Git stash
        (deny "git stash")
        (deny "git stash push *")
        (deny "git stash pop *")
        (deny "git stash apply *")
        (deny "git stash drop *")
        (deny "git stash clear *")
        (deny "git stash save *")
        (deny "git stash create *")
        (deny "git stash store *")

        # Git branch mutations
        (deny "git branch -d *")
        (deny "git branch -D *")
        (deny "git branch --delete *")
        (deny "git branch -m *")
        (deny "git branch -M *")
        (deny "git branch --move *")
        (deny "git branch -c *")
        (deny "git branch -C *")
        (deny "git branch --copy *")
        (deny "git branch -f *")
        (deny "git branch --force *")
        (deny "git branch -u *")
        (deny "git branch --set-upstream-to *")
        (deny "git branch --unset-upstream *")
        (deny "git branch --edit-description *")

        # Git tag mutations
        (deny "git tag ?*")

        # Git remote mutations
        (deny "git remote add *")
        (deny "git remote remove *")
        (deny "git remote rename *")
        (deny "git remote set-url *")
        (deny "git remote set-head *")
        (deny "git remote set-branches *")
        (deny "git remote prune *")
        (deny "git remote update *")

        # Git reflog mutations
        (deny "git reflog expire *")
        (deny "git reflog delete *")

        # Git worktree mutations
        (deny "git worktree add *")
        (deny "git worktree remove *")
        (deny "git worktree move *")
        (deny "git worktree prune *")

        # Git submodule mutations
        (deny "git submodule add *")
        (deny "git submodule update *")
        (deny "git submodule init *")
        (deny "git submodule deinit *")

        # Git notes mutations
        (deny "git notes add *")
        (deny "git notes append *")
        (deny "git notes remove *")
        (deny "git notes edit *")

        # GitHub CLI mutations
        (deny "gh pr checkout *")
        (deny "gh pr merge *")
        (deny "gh pr close *")
        (deny "gh pr reopen *")
        (deny "gh pr edit *")
        (deny "gh pr comment *")
        (deny "gh pr review *")
        (deny "gh pr create *")
        (deny "gh pr update-branch *")
        (deny "gh pr ready *")
        (deny "gh pr lock *")
        (deny "gh pr unlock *")
        (deny "gh issue create *")
        (deny "gh issue close *")
        (deny "gh issue reopen *")
        (deny "gh issue edit *")
        (deny "gh issue comment *")
        (deny "gh issue transfer *")
        (deny "gh issue lock *")
        (deny "gh issue unlock *")
        (deny "gh issue delete *")
        (deny "gh repo create *")
        (deny "gh repo delete *")
        (deny "gh repo edit *")
        (deny "gh repo archive *")
        (deny "gh repo unarchive *")
        (deny "gh repo clone *")
        (deny "gh repo sync *")
        (deny "gh repo rename *")
        (deny "gh release create *")
        (deny "gh release delete *")
        (deny "gh release edit *")
        (deny "gh release upload *")
        (deny "gh workflow run *")
        (deny "gh workflow enable *")
        (deny "gh workflow disable *")
        (deny "gh workflow delete *")
        (deny "gh run cancel *")
        (deny "gh run rerun *")
        (deny "gh run delete *")
        (deny "gh secret set *")
        (deny "gh secret remove *")
        (deny "gh secret delete *")
        (deny "gh variable set *")
        (deny "gh variable remove *")
        (deny "gh variable delete *")
        (deny "gh auth login *")
        (deny "gh auth logout *")
        (deny "gh auth refresh *")
        (deny "gh alias set *")
        (deny "gh alias delete *")
        (deny "gh ssh-key add *")
        (deny "gh ssh-key delete *")
        (deny "gh gpg-key add *")
        (deny "gh gpg-key delete *")
        (deny "gh codespace create *")
        (deny "gh codespace delete *")
        (deny "gh codespace stop *")
        (deny "gh codespace restart *")
        (deny "gh extension install *")
        (deny "gh extension remove *")
        (deny "gh extension upgrade *")
        (deny "gh gist create *")
        (deny "gh gist edit *")
        (deny "gh label create *")
        (deny "gh label delete *")
        (deny "gh label edit *")
        (deny "gh cache delete *")
        # gh api mutating methods
        (deny "gh api -X POST *")
        (deny "gh api -X PUT *")
        (deny "gh api -X PATCH *")
        (deny "gh api -X DELETE *")
        (deny "gh api --method POST *")
        (deny "gh api --method PUT *")
        (deny "gh api --method PATCH *")
        (deny "gh api --method DELETE *")
        (deny "gh api -F *")
        (deny "gh api --raw-field *")
        (deny "gh api --field *")
      ]
      # All git mutation denies (bare, -C, and global-option prefixes) are
      # generated from `gitMutating` x `gitPrefixes` in the let-block above.
      ++ gitMutationDenies;

      providers = {
        rustingstrata = {
          name = "RustingStrata (router)";
          package = "@opencode/ai/providers/openai-compatible";
          settings = {
            baseURL = s.baseURL;
            apiKey = s.apiKey;
          };
          models = {
            qwen4-35b-a3b = {
              modelID = "Qwen4-35B-A3B-UD-IQ4_NL";
              name = "Qwen4-35B-A3B (local)";
              capabilities = {
                tools = true;
                input = [
                  "text"
                  "image"
                ];
                output = [ "text" ];
                reasoning = {
                  supported = true;
                  toggle = true;
                  effort = [
                    "low"
                    "high"
                    "xhigh"
                  ];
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

  systemd.user.services.opencode-web.Service.Restart = lib.mkForce "on-failure";
}
