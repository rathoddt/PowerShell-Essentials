#  └── 02-customer-churn-mlops-platform/
#     ├── README.md
#     ├── problem.md
#     ├── requirements.txt
#     ├── config/
#     │   └── model_config.yaml
#     ├── data/
#     │   └── .gitignore
#     ├── src/
#     │   ├── data/
#     │   ├── features/
#     │   ├── models/
#     │   ├── experiments/
#     │   ├── registry/
#     │   ├── monitoring/
#     │   └── deployment/
#     ├── pipelines/
#     │   └── churn_training_pipeline.py
#     ├── tests/
#     ├── dvc.yaml
#     ├── params.yaml
#     └── solution.py
$root = "02-customer-churn-mlops-platform"

$directories = @(
    "$root\config",
    "$root\data",
    "$root\src\data",
    "$root\src\features",
    "$root\src\models",
    "$root\src\experiments",
    "$root\src\registry",
    "$root\src\monitoring",
    "$root\src\deployment",
    "$root\pipelines",
    "$root\tests"
)

# Create directories
foreach ($dir in $directories) {
    New-Item -ItemType Directory -Path $dir -Force | Out-Null
}

# Create files
$files = @(
    "$root\README.md",
    "$root\problem.md",
    "$root\requirements.txt",
    "$root\config\model_config.yaml",
    "$root\data\.gitignore",
    "$root\pipelines\churn_training_pipeline.py",
    "$root\dvc.yaml",
    "$root\params.yaml",
    "$root\solution.py"
)

foreach ($file in $files) {
    New-Item -ItemType File -Path $file -Force | Out-Null
}

Write-Host "`nDirectory structure created successfully!" -ForegroundColor Green
tree $root /F