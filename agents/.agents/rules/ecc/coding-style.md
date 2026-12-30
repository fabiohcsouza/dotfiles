# Coding style

Fixed limits (the rest is ponytail and `../preferences.md`):

- Function: 50 lines. File: 200-400 typical, 800 ceiling (tests, generated and
  vendored files excepted; anything else over it states why).

- Nesting: 4 levels; early returns before that.

- Organize by feature, not by type.

- Same subject, one folder. Two files that share a prefix become a folder named
  for the subject, with short names inside that do not repeat it. A lone file
  stays flat. The folder's main piece may carry its name (`diff/diff.py`):

  ```text
  diff.py, diff_parse.py, diff_review.py   ->  diff/diff.py, parse.py, review.py
  user_model.py, user_service.py           ->  users/models.py, service.py
  test_diff_parse.py, test_diff_review.py  ->  tests/diff/test_parse.py, test_review.py
  backup_db.sh, backup_files.sh            ->  backup/db.sh, files.sh
  InvoiceForm.tsx, InvoiceList.tsx         ->  invoice/Form.tsx, List.tsx
  ```

  Apply it to new files, and to old ones when you are already working in that
  area; do not rename a project only for this.

- Images, fonts and other static files live in `assets/`, one folder per kind:
  `assets/images/`, `assets/icons/`, `assets/fonts/`, `assets/css/`, `assets/js/`.
  Only folders in use; lowercase descriptive names (`login-dark.png`, not `image1.png`).
  Framework-fixed locations win (Vite: `src/assets/`, `public/`; FastAPI: `static/`).
  Moving a file → update every reference in the same commit.
  Docs: pictures in `docs/assets/images/` (or root `assets/images/` if the site build
  gathers them), scripts in `scripts/`. `docs/` holds pages only.

- No abstraction before the second caller. A deliberate boundary (storage behind
  an interface) is not one.

- Validate at system boundaries; never trust external data.

- Never swallow an error silently.

- Magic number → named constant.
