# DBT Project - Snowflake Data Transformation

A professional dbt (data build tool) project for transforming and modeling data in Snowflake. This project follows dbt best practices and includes models, tests, and documentation.

## 📋 Table of Contents

- [Overview](#overview)
- [Prerequisites](#prerequisites)
- [Project Structure](#project-structure)
- [Setup](#setup)
- [Usage](#usage)
- [Configuration](#configuration)
- [Development](#development)
- [Contributing](#contributing)

## 🎯 Overview

This dbt project is designed to transform raw data in Snowflake into analytics-ready models. It includes:

- **Models**: SQL transformations organized in a logical structure
- **Tests**: Data quality tests to ensure model reliability
- **Documentation**: Comprehensive documentation for all models
- **Macros**: Reusable SQL snippets for common transformations

## 📦 Prerequisites

- Python 3.8+
- [uv](https://github.com/astral-sh/uv) package manager
- Snowflake account with appropriate permissions
- dbt-core and dbt-snowflake

## 📁 Project Structure

```
.
├── nit_dbt/              # Main dbt project directory
│   ├── models/          # dbt models (SQL files)
│   │   └── example/     # Example models
│   ├── macros/          # Reusable SQL macros
│   ├── tests/           # Custom data tests
│   ├── seeds/           # CSV files to be loaded
│   ├── snapshots/       # Snapshot configurations
│   ├── analyses/        # Ad-hoc analysis queries
│   └── dbt_project.yml  # dbt project configuration
├── main.py              # Python entry point
├── requirements.txt     # Python dependencies
├── pyproject.toml       # Project metadata
└── README.md           # This file
```

## 🚀 Setup

### 1. Clone the Repository

```bash
git clone <repository-url>
cd DBT
```

### 2. Install Dependencies

Using `uv` (recommended):

```bash
uv sync
```

Or using pip:

```bash
pip install -r requirements.txt
```

### 3. Configure dbt Profile

Create or update your dbt profile at `~/.dbt/profiles.yml`:

```yaml
nit_dbt:
  target: dev
  outputs:
    dev:
      type: snowflake
      account: <your-account>
      user: <your-username>
      password: <your-password>
      role: <your-role>
      database: DBT_YOUTUBE_AL
      warehouse: COMPUTE_WH
      schema: SOURCE
      threads: 1
```

### 4. Verify Connection

```bash
cd nit_dbt
uv run dbt debug
```

## 💻 Usage

### Running dbt Commands

All dbt commands should be run from the `nit_dbt` directory using `uv run`:

```bash
cd nit_dbt

# Run all models
uv run dbt run

# Run specific model
uv run dbt run --select my_first_dbt_model

# Run tests
uv run dbt test

# Generate documentation
uv run dbt docs generate
uv run dbt docs serve

# Compile models
uv run dbt compile

# Clean build artifacts
uv run dbt clean
```

### Snowflake Warehouse Management

If your warehouse is suspended, resume it in Snowflake:

```sql
ALTER WAREHOUSE COMPUTE_WH RESUME;
```

## ⚙️ Configuration

### Project Configuration

The main project configuration is in `nit_dbt/dbt_project.yml`. Key settings:

- **Project Name**: `nit_dbt`
- **Profile**: `nit_dbt`
- **Database**: `DBT_YOUTUBE_AL`
- **Default Schema**: `SOURCE`

### Model Configuration

Models can be configured in `dbt_project.yml` or using `{{ config() }}` in model files. Example models are configured as views by default.

## 🔧 Development

### Adding New Models

1. Create a new SQL file in `nit_dbt/models/`
2. Write your transformation SQL
3. Add tests in `schema.yml`
4. Run `uv run dbt run --select <model_name>` to test

### Running Tests

```bash
# Run all tests
uv run dbt test

# Run tests for specific model
uv run dbt test --select my_first_dbt_model
```

### Environment Setup

To verify you're in the correct environment:

```bash
uv run python -c "import sys; print(sys.prefix)"
# Should print: <your-project-path>/.venv
```

## 📝 Contributing

1. Create a feature branch: `git checkout -b feature/your-feature-name`
2. Make your changes
3. Test your changes: `uv run dbt run` and `uv run dbt test`
4. Commit your changes: `git commit -m "Add: description of changes"`
5. Push to the branch: `git push origin feature/your-feature-name`
6. Open a Pull Request

## 📚 Resources

- [dbt Documentation](https://docs.getdbt.com/docs/introduction)
- [dbt Discourse](https://discourse.getdbt.com/)
- [dbt Community Slack](https://community.getdbt.com/)
- [Snowflake Documentation](https://docs.snowflake.com/)

## 📄 License

This project is licensed under the MIT License - see the LICENSE file for details.

---

**Note**: Make sure to never commit sensitive information like passwords or API keys. Use environment variables or dbt profiles for configuration.

