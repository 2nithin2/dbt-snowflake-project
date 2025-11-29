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

git things
    git branch -m main : rename master branch
    git add . : to select all files

snowflake
creating a db:DBT_YOUTUBE_AL
creating a schema :source
select table from ui > from file> uploaded all data  files from anshu lamba git hub repo from dbt master class

heiracry: project>connection>
dbt init: to creating project name >Your new dbt project "nit_dbt" was created!
select database: snowflake>
account (https://<this_value>.snowflakecomputing.com): lmvvrkl-dv27771  (specific value)
using snow flake ui go to account details and get useraname, passwoord , role,warehouse
in snowflake if warehouse is suspend then
    show warehouses: to see how many warehouses are available
    ALTER WAREHOUSE COMPUTE_WH RESUME: this cmd starts warehouse
    show warehouses: can check status of wh
example:    
        role (dev role): ACCOUNTADMIN
        warehouse (warehouse name): COMPUTE_WH
        database (default database that dbt will build objects in): DBT_YOUTUBE_AL
        schema (default schema that dbt will build objects in): SOURCE
        threads (1 or more) [1]: 1
        19:56:48  Profile nit_dbt written to C:\Users\nithi\.dbt\profiles.yml using target's profile_template.yml and your supplied values. Run 'dbt debug' to validate the connection.
cd nit_dbt: changed directory to project
result: failed 
status 
20:04:14    Connection test: [ERROR]

20:04:14  1 check failed:
20:04:14  dbt was unable to connect to the specified database.
The database returned the following error:

  >Database Error
  250001 (08001): Failed to connect to DB: 
  .snowflakecomputing.com:443. Incorrect username or password was specified.

Check your database credentials and try again. For more information, visit:
https://docs.getdbt.com/docs/configure-your-profile

connection created succesfully

till 1:22:01 we done creating connection and everything

## 2025-10-25
    Think of this as opening the shop: turn on the lights (env), check the kitchen (warehouse), and start cooking (dbt).

    Commands (use uv run …, no manual activate needed)
    cd D:\DBT\nit_dbt
    uv run python -c "import sys; print(sys.prefix)"             # should print D:\DBT\.venv
    uv run dbt --version
    uv run dbt debug                                             # sanity check


    If the warehouse is suspended:

    -- in Snowflake worksheet (or run once yesterday as you did)
    ALTER WAREHOUSE COMPUTE_WH RESUME;
    now we have to install power user for dbt in extensions then we have to * setup select python interpretor
    * configure {item : values} = {*.sql : jinja-sql },{*.yml:jinja-yaml}
    then select associate files