{ghaPins, ...}: {
  flake.actions-nix.workflows.".github/workflows/gen-sitemap.yml" = {
    on = {
      push = {
        branches = ["main"];
        paths-ignore = [
          ".github/**"
          # Merging a sitemap update must not start another update.
          "static/sitemap.xml"
        ];
      };
      workflow_dispatch = {};
    };

    concurrency = {
      group = "sitemap-update";
      cancel-in-progress = false;
    };

    jobs.gen-sitemap = {
      # Manual dispatches from other branches must not run with write access.
      "if" = "github.ref == 'refs/heads/main'";
      permissions = {
        contents = "write";
        pull-requests = "write";
      };
      steps = [
        {
          name = "Checkout main";
          uses = ghaPins.checkout;
          "with" = {
            ref = "main";
            # The generator uses each file's last commit date for lastmod.
            fetch-depth = 0;
            persist-credentials = false;
          };
        }
        {
          name = "Generate the sitemap";
          run = ''
            PYTHONDONTWRITEBYTECODE=1 python3 -m unittest discover -s scripts -p 'test_*.py'
            python3 scripts/generate_sitemap.py --base-url https://www.qezta.com/
          '';
        }
        {
          name = "Create or update sitemap pull request";
          uses = ghaPins.createPullRequest;
          "with" = {
            base = "main";
            branch = "automation/update-sitemap";
            add-paths = "static/sitemap.xml";
            commit-message = "chore(sitemap): update sitemap";
            title = "chore(sitemap): update sitemap";
            body = "Update static/sitemap.xml using the sitemap generator.";
            author = "github-actions[bot] <41898282+github-actions[bot]@users.noreply.github.com>";
            delete-branch = true;
          };
        }
      ];
    };
  };
}
