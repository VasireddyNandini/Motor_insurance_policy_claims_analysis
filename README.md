# Motor Insurance Claims & Policy Analytics

## Project Overview

The **Motor Insurance Claims & Policy Analytics** project focuses on analyzing motor insurance data to understand policy performance, premium collections, claim behavior, settlement efficiency, customer patterns, and vehicle-related risks.

The project uses Python for data processing and analysis, Pandas and NumPy for data manipulation, Matplotlib and Seaborn for visualization, and Streamlit to develop an interactive business analytics dashboard.

The application transforms raw insurance data into meaningful business insights that help management make data-driven decisions.

## Business Problem

Motor insurance companies manage large volumes of customer, vehicle, policy, claim, and payment information.

Analyzing these records manually makes it difficult to identify claim trends, monitor policy performance, understand premium collections, and detect high-risk segments.

This project provides a centralized analytics solution to:

- Monitor policy activity and premium collections.
- Analyze claim frequency, status, and severity.
- Identify high-risk vehicle and customer segments.
- Evaluate claim settlement performance.
- Compare premium amounts with claim costs.
- Generate actionable business recommendations.

## Project Objectives

- Load and manage multiple related insurance datasets.
- Validate data quality and table relationships.
- Clean missing values, duplicates, and inconsistent records.
- Create derived analytical columns.
- Perform Exploratory Data Analysis (EDA).
- Calculate important insurance KPIs.
- Identify business patterns and insights.
- Develop an interactive Streamlit dashboard.
- Implement automated testing using Pytest.
- Containerize the application using Docker.
- Deploy the application on AWS EC2 using Amazon ECR.

## Technology Stack

| Category | Technologies |
|---|---|
| Programming | Python |
| Data Analysis | Pandas, NumPy |
| Visualization | Matplotlib, Seaborn |
| Development | Jupyter Notebook |
| Dashboard | Streamlit |
| Database Format | CSV |
| Testing | Pytest |
| Version Control | Git, GitHub |
| Containerization | Docker |
| Cloud | AWS EC2, Amazon ECR, AWS IAM |

## Dataset Description

The project uses five related CSV datasets.

| Dataset | Description |
|---|---|
| customers.csv | Customer details and demographics |
| vehicles.csv | Vehicle information and attributes |
| policies.csv | Insurance policy and premium details |
| claims.csv | Insurance claim records and status |
| payments.csv | Claim payment and settlement details |

### Data Relationships

The project follows a relational data model:

- Customers are connected to policies using `customer_id`.
- Vehicles are connected to policies using `vehicle_id`.
- Policies are connected to claims using `policy_id`.
- Claims are connected to payments using `claim_id`.

These relationships help perform combined analysis across customers, vehicles, policies, claims, and payments.

## Project Structure

```text
motor_insurance_analytics/
│
├── data/
│   ├── raw/
│   │   ├── customers.csv
│   │   ├── policies.csv
│   │   ├── vehicles.csv
│   │   ├── claims.csv
│   │   └── payments.csv
│   │
│   └── cleaned/
│       ├── customers_cleaned.csv
│       ├── policies_cleaned.csv
│       ├── vehicles_cleaned.csv
│       ├── claims_cleaned.csv
│       └── payments_cleaned.csv
│
├── notebooks/
│   └── insurance_analysis.ipynb
│
├── src/
│   ├── __init__.py
│   ├── data_loader.py
│   ├── validation.py
│   ├── data_cleaner.py
│   ├── insurance_analysis.py
│   ├── visualization.py
│   ├── insights.py
│   └── logger.py
│
├── app/
│   └── streamlit_app.py
│
├── reports/
│   └── business_report.md
│
├── tests/
│   ├── test_pipeline.py
│   ├── test_analysis.py
│   └── test_validation.py
│
├── logs/
│   └── pipeline.log
│
├── run_pipeline.py
├── requirements.txt
├── Dockerfile
├── .dockerignore
├── .gitignore
└── README.md
```

## Data Cleaning and Processing

A reusable data cleaning pipeline is implemented to prepare the raw datasets for analysis.

The pipeline includes:

1. Loading all five related datasets.
2. Validating table structures and relationships.
3. Handling missing values.
4. Removing duplicate records.
5. Cleaning text columns.
6. Converting and validating date columns.
7. Validating numeric values.
8. Applying business rule validations.
9. Creating derived analytical columns.
10. Saving cleaned datasets.

### Derived Columns

| Column | Description |
|---|---|
| policy_duration_days | Difference between policy end and start dates |
| customer_age | Customer age calculated from date of birth |
| vehicle_age | Age of the vehicle |
| claim_processing_days | Time taken for claim approval |
| claim_settlement_days | Time taken for claim settlement |
| claim_to_premium_ratio | Claim amount compared with premium |
| claim_to_coverage_ratio | Claim amount compared with coverage |
| paid_claim_ratio | Payment amount compared with claim amount |
| policy_active_flag | Indicates whether a policy is active |

### Run the Data Pipeline

```bash
python run_pipeline.py
```

## Key Performance Indicators (KPIs)

The project calculates the following insurance KPIs:

| KPI | Description |
|---|---|
| Total Customers | Total unique customers |
| Total Policies | Total unique insurance policies |
| Active Policies | Number of active policies |
| Total Premium | Sum of premium amounts |
| Average Premium | Average premium per policy |
| Total Claims | Total unique claims |
| Total Claim Amount | Sum of claim amounts |
| Average Claim Amount | Average claim amount |
| Claim Approval Rate | Percentage of approved claims |
| Claim Rejection Rate | Percentage of rejected claims |
| Average Settlement Days | Average claim settlement duration |
| Claim-to-Premium Ratio | Claim amount compared with premium |
| Paid Claim Ratio | Payment amount compared with claim amount |

## Exploratory Data Analysis (EDA)

The project performs three types of exploratory data analysis.

**1. Univariate Analysis**
- Premium distribution.
- Claim amount distribution.
- Customer age distribution.
- Vehicle age distribution.
- Policy status.
- Claim status.
- Claim type.
- Vehicle type.

**2. Bivariate Analysis**
- Premium vs. policy type.
- Claim amount vs. vehicle type.
- Vehicle age vs. claim amount.
- Customer age vs. claim frequency.
- Region vs. claim amount.
- Claim status vs. settlement time.

**3. Multivariate Analysis**
- Policy type, vehicle type, and claim amount.
- Region, claim type, and claim severity.
- Vehicle age, vehicle type, and claim amount.
- Customer age, policy type, premium, and claims.

## Business Questions

The analysis addresses the following questions:

1. How many policies are active, expired, cancelled, and renewed?
2. Which policy types generate the highest premium?
3. How many claims are approved, rejected, and pending?
4. What are the total and average claim amounts?
5. Which vehicle types generate more claims?
6. Which regions have higher claim frequency or severity?
7. Which customer segments generate higher claim values?
8. What is the average claim settlement time?
9. Which claim types are most common?
10. How does premium compare with claim cost?
11. Which policy types have higher claim ratios?
12. Which customer age groups and vehicle groups show different claim patterns?

## Streamlit Dashboard

The project provides an interactive dashboard with the following analytical pages:

| Dashboard Page | Key Features |
|---|---|
| Executive Overview | Insurance KPIs and overall performance |
| Policy Analysis | Policy status, types, and premium trends |
| Claims Analysis | Claim volume, status, type, and severity |
| Customer Analysis | Customer segmentation and claim patterns |
| Vehicle Analysis | Vehicle types, makes, age, and claim patterns |
| Premium & Risk | Premium analysis and risk ratios |
| Insights & Recommendations | Business patterns and recommendations |

### Dashboard Filters

Users can filter the dashboard using:

- Policy Type
- Policy Status
- Claim Status
- Claim Type
- Vehicle Type
- Vehicle Make
- State / City
- Damage Severity
- Date Range

The filters dynamically update the KPIs, charts, patterns, and business insights.

## Business Insights and Recommendations

The project identifies important business patterns using actual dataset values.

Each insight follows four stages:

- **Pattern:** Identifies unusual or important behavior.
- **Evidence:** Provides supporting metrics and comparisons.
- **Business Meaning:** Explains why the pattern matters.
- **Recommendation:** Suggests actions for business improvement.

The analysis focuses on identifying high claim-cost segments, regional claim patterns, vehicle-related risks, and policy profitability indicators.

## Installation and Setup

### 1. Clone the Repository

```bash
git clone <YOUR_GITHUB_REPOSITORY_URL>
cd motor_insurance_analytics
```

### 2. Create a Virtual Environment

```bash
python -m venv venv
```

Activate the environment:

Windows:

```bash
venv\Scripts\activate
```

Linux / macOS:

```bash
source venv/bin/activate
```

### 3. Install Dependencies

```bash
pip install -r requirements.txt
```

### 4. Run the Data Pipeline

```bash
python run_pipeline.py
```

### 5. Run the Streamlit Dashboard

```bash
streamlit run app/streamlit_app.py
```

Open the application in your browser:

```text
http://localhost:8501
```

## Testing

Pytest is used to validate the data pipeline, cleaning functions, validation logic, and KPI calculations.

Run all tests:

```bash
pytest -v
```

Test modules:

- `test_pipeline.py`
- `test_analysis.py`
- `test_validation.py`

## Logging

The project implements logging to track:

- Pipeline execution.
- Dataset loading.
- Data validation.
- Data cleaning.
- Output generation.
- Errors and exceptions.

Log file:

```text
logs/pipeline.log
```

## Docker Deployment

### Build Docker Image

```bash
docker build -t motor-insurance-analytics .
```

### Run Docker Container

```bash
docker run -p 8501:8501 motor-insurance-analytics
```

The Streamlit dashboard can then be accessed through:

```text
http://localhost:8501
```

## AWS Deployment

The application is deployed using AWS cloud services.

**Deployment Architecture:**

1. Build the Docker image.
2. Create an Amazon ECR repository.
3. Authenticate Docker with Amazon ECR.
4. Push the Docker image to ECR.
5. Configure AWS IAM permissions.
6. Launch an EC2 instance.
7. Install and configure Docker on EC2.
8. Pull the image from Amazon ECR.
9. Run the Docker container.
10. Configure the required security group port.
11. Access and verify the live Streamlit application.

### AWS Services Used

| AWS Service | Purpose |
|---|---|
| Amazon EC2 | Hosts the Streamlit application |
| Amazon ECR | Stores Docker images |
| AWS IAM | Manages access and permissions |

## Business Value

This project helps motor insurance companies:

- Monitor policy portfolio performance.
- Understand premium collection patterns.
- Identify claim-heavy vehicle categories.
- Analyze claim settlement efficiency.
- Detect high-risk customer and regional segments.
- Compare premium revenue with claim expenses.
- Support data-driven insurance business decisions.

## Future Enhancements

- Integrate real-time insurance data.
- Add advanced predictive analytics.
- Develop automated claim-risk monitoring.
- Integrate additional data sources.
- Improve dashboard reporting capabilities.

## Live Application

**Streamlit Dashboard:** [Add your deployed AWS EC2 application URL]

**GitHub Repository:** [Add your GitHub repository URL]

## Author

**Nandini Vasireddy**

Motor Insurance Claims & Policy Analytics

*Internship Project | Data Analytics & Business Analytics*

---

*This project follows the standardized internship project specification. The implementation, analysis, patterns, insights, and recommendations are based on the assigned dataset.*
