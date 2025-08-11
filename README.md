📌 Overview
This project automates end-to-end testing of the SauceDemo web application using Robot Framework with Python.
The framework is designed using Page Object Model (POM) architecture, ensuring clean, maintainable, and scalable test scripts.
It also leverages dynamic XPath, smart waits, and robust validations to improve test stability, along with Excel-based data fetching to enable data-driven testing.

🚀 Features
E2E Test Coverage – Automates login, product selection, cart, checkout, and logout.

POM Architecture – Separates locators, actions, and test cases for better maintainability.

Dynamic XPath – Handles UI changes without frequent locator updates.

Smart Waits – Reduces flakiness and improves test reliability.

Excel-Driven Data – Enables parameterized and scalable testing.

Robust Validations – Verifies UI, data integrity, and functional correctness.

🛠 Tech Stack
Robot Framework

Python 3.x

SeleniumLibrary

OpenPyXL (for Excel handling)

📂 Project Structure

SauceDemo_Automation/
│-- CustomeLibrary/
│   │-- Common.robot         # Reusable keywords
│   │-- resource.robot        # Excel reading utility
│-- Main/
│   │-- MainExecutor.robot  # Main test suite
│-- data/
│   │-- excel_data.xlsx         # Test input data
│-- PageObjects/
│   │-- Loactor files.robot    # POM 
│-- Pages/
│   │-- Webpages files.robot     
│-- reports/                   # Generated logs & reports
│-- requirements.txt           # Dependencies

⚙️ Setup & Installation
Install Dependencies
pip install -r requirements.txt

Run Tests
robot Main/MainExecutor.robot
View Reports

📝 Usage
Update data/excel_data.xlsx with new test values.

Add new test cases in tests/ folder following POM structure.

🔒 Best Practices Followed
Page Object Model for maintainability.

Dynamic locators to reduce maintenance overhead.

Data-driven approach for scalability.

Clear separation of concerns between test cases, keywords, and data.

