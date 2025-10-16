#work log
## 2025-10-16
uv add inint :for virtual environment
uv add dbt-core      :for add dbt core
uv add dbt-snowflake :for adding snowflake 
checklist to confirm are we in environment:
    uv run python -c "import sys; print(sys.prefix)"   :to check environment is active or not D:\DBT\.venv → you’re inside the uv environment ✅
    uv run python -c "import sys; print(sys.executable)" should show .venv\Scripts\python.exe when active.
    uv run python -m site   :check that USER_SITE or site-packages lives under .venv.
uv run dbt : run dbt inside environment
   ❌ dbt alone doesn’t work because PowerShell doesn’t know where it is.
    ✅ uv run dbt works because uv runs inside your .venv.
    ✅ .venv\Scripts\Activate + dbt also works, but needs temporary policy bypass.


    git branch -m main : rename master branch
    git add . 
