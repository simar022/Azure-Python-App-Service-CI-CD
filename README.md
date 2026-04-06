# Azure Professional FastAPI Application

A production-ready FastAPI application designed for deployment on Azure App Service with Docker containerization and Infrastructure as Code support.

## 🚀 Features

- **FastAPI Framework**: Modern, fast (high-performance) web framework for building APIs with Python
- **Azure App Service Ready**: Configured for seamless deployment on Azure cloud platform
- **Docker Support**: Multi-stage Docker build for optimized production images
- **Infrastructure as Code**: Terraform configuration for Azure resources
- **Data Science Ready**: Includes pandas, numpy, and scikit-learn for ML/data analysis workloads
- **CI/CD Pipeline**: GitHub Actions workflow for automated deployment
- **Health Checks**: Built-in health check endpoints for Azure monitoring
- **API Versioning**: Structured API v1 routing for future scalability

## 📋 Prerequisites

- Python 3.11+
- Docker (for containerization)
- Terraform (for infrastructure deployment)
- Azure subscription (for Azure deployment)
- pip or poetry (Python package manager)

## 🔧 Installation

### Local Setup

1. **Clone the repository**

   ```bash
   git clone <repository-url>
   cd fastapi-app
   ```

2. **Create a virtual environment**

   ```bash
   python -m venv venv
   source venv/bin/activate  # On Windows: venv\Scripts\activate
   ```

3. **Install dependencies**

   ```bash
   pip install -r requirements.txt
   ```

## 🏃 Running the Application

### Local Development

```bash
uvicorn app.main:app --reload --host 0.0.0.0 --port 8000
```

The API will be available at `http://localhost:8000`

### Using Docker

1. **Build the Docker image**

   ```bash
   docker build -t fastapi-app:latest .
   ```

2. **Run the container**

   ```bash
   docker run -p 8000:8000 fastapi-app:latest
   ```

## 📚 API Documentation

Once the application is running, access the interactive API documentation:

- **Swagger UI**: `http://localhost:8000/docs`
- **ReDoc**: `http://localhost:8000/redoc`
- **OpenAPI JSON**: `http://localhost:8000/openapi.json`

### Available Endpoints

| Method | Endpoint | Description |
| ------ | -------- | ----------- |
| GET | `/` | Root endpoint - checks if service is online |
| GET | `/health` | Health check endpoint for Azure monitoring |
| GET | `/api/v1/compute` | Data computation endpoint (returns Pandas data summary) |

## 🏗️ Project Structure

```text
fastapi-app/
├── app/                          # Main application directory
│   ├── __init__.py              # Package initialization
│   ├── main.py                  # FastAPI application setup
│   ├── api/
│   │   ├── __init__.py
│   │   └── v1.py                # Version 1 API routes
│   ├── core/
│   │   ├── __init__.py
│   │   └── config.py            # Application settings and configuration
│   ├── schemas/
│   │   ├── __init__.py
│   │   └── item.py              # Pydantic data models
│   └── terraf/                  # Terraform utilities (if any)
├── terraform/                    # Infrastructure as Code
│   ├── main.tf                  # Terraform main configuration
│   └── variables.tf             # Terraform variables
├── Dockerfile                    # Multi-stage Docker build configuration
├── requirements.txt             # Python dependencies
└── README.md                    # This file
```

## 🔐 Environment Variables

Configure the following environment variables in Azure App Service:

| Variable | Default | Description |
| -------- | ------- | ----------- |
| `PROJECT_NAME` | Azure Professional FastAPI | Application display name |
| `API_V1_STR` | /api/v1 | API v1 route prefix |
| `DATABASE_URL` | None | Database connection string (optional) |

Set these variables in Azure App Service → Configuration → Application settings.

## 🚢 Deployment

### Deploy to Azure App Service

1. **Using Terraform**

   ```bash
   cd terraform
   terraform init
   terraform plan
   terraform apply
   ```

2. **Using GitHub Actions**
   The repository includes a GitHub Actions workflow (`.github/workflows/deploy.yml`) that automatically:
   - Builds the Docker image
   - Pushes to Azure Container Registry
   - Deploys to Azure App Service

   Ensure the following secrets are configured in GitHub:
   - `AZURE_CREDENTIALS`: Azure service principal credentials
   - `REGISTRY_LOGIN_SERVER`: Azure Container Registry server
   - `REGISTRY_USERNAME`: Container registry username
   - `REGISTRY_PASSWORD`: Container registry password

## 🐳 Docker Details

The Dockerfile uses a **multi-stage build** approach:

1. **Builder Stage**: Installs build dependencies and Python packages
2. **Final Stage**: Creates a lean production image with only runtime dependencies

This reduces image size and improves security by excluding build tools from the final image.

## 📦 Dependencies

Core dependencies specified in `requirements.txt`:

- **fastapi[standard]** (0.110.0) - Web framework
- **uvicorn** (0.27.1) - ASGI server
- **pydantic-settings** (2.2.1) - Settings management
- **pandas** (2.2.1) - Data manipulation
- **numpy** (1.26.4) - Numerical computing
- **scikit-learn** (1.4.1.post1) - Machine learning
- **httpx** (0.27.0) - HTTP client
- **python-multipart** (0.0.9) - File upload support

## 🔍 Health Monitoring

The application exposes two monitoring endpoints:

- **Root Check** (`GET /`): Returns online status and message
- **Health Check** (`GET /health`): Returns health status, used by Azure for monitoring and auto-healing

## 🤝 Contributing

1. Create a feature branch: `git checkout -b feature/your-feature`
2. Commit changes: `git commit -am 'Add new feature'`
3. Push to branch: `git push origin feature/your-feature`
4. Submit a pull request

## 📄 License

This project is licensed under the MIT License - see the LICENSE file for details.

## 🆘 Troubleshooting

### Application won't start locally

- Ensure Python 3.11+ is installed
- Verify all dependencies are installed: `pip install -r requirements.txt`
- Check that port 8000 is not in use

### Docker build fails

- Ensure Docker is installed and running
- Try building with: `docker build --no-cache -t fastapi-app .`

### Azure deployment issues

- Verify Terraform configuration is correct
- Check Azure credentials and permissions
- Review GitHub Actions logs for deployment details

## 📞 Support

For issues and questions, please create an issue in the repository.

---

**Last Updated**: 2026-04-06
