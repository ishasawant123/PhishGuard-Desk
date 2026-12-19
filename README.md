# PhishGuard Desk – URL & Email Triage System

## About the Project

PhishGuard Desk is a web-based Cybersecurity Security Operations Center (SOC) triage portal developed using ASP.NET Web Forms and MySQL.

The system is designed to provide a centralized platform for reporting suspicious emails and URLs, managing phishing incidents, viewing security advisories, and inspecting phishing detection rules.

It demonstrates important ASP.NET Web Forms concepts along with database connectivity and state management techniques.

## Technologies Used

- **Frontend:** ASP.NET Web Forms, HTML, CSS
- **Backend:** C#
- **Framework:** .NET Framework 4.7.2
- **Database:** MySQL
- **Database Connectivity:** ADO.NET
- **IDE:** Microsoft Visual Studio

## Project Modules

### 1. SOC Hub
- Displays security advisories.
- Provides an automatic threat-intelligence image feed.
- Displays common phishing attack vectors.
- Uses AJAX partial-page updates and Timer controls.

### 2. Incident Queue
- Manages phishing incident records.
- Supports database insert, update and delete operations.
- Demonstrates connected and disconnected ADO.NET operations.
- Uses GridView, FormView and DataCache.

### 3. Report Phishing
- Allows users to submit suspicious sender and URL information.
- Includes input validation controls.
- Supports incident severity selection.
- Allows evidence file uploads.

### 4. Rules & Badge Studio
- Displays phishing detection rules.
- Uses DropDownList and DetailsView controls.
- Demonstrates ViewState and HiddenField.
- Supports dynamic analyst status badge customization.

### 5. Analyst Login
- Provides an analyst sign-in interface.
- Demonstrates Session and HttpCookie management.
- Uses QueryString to pass contextual information.
- Supports session termination.

## Key Features

- Centralized phishing incident management.
- Suspicious URL and email reporting.
- Evidence file upload functionality.
- Security advisory dashboard.
- Phishing detection rule inspection.
- MySQL database integration.
- ASP.NET state management demonstrations.
- Connected and disconnected database operations.

## Database

The project uses MySQL for storing and managing incident-related records.

Database name used in the project: `collegedb`

Configure your own local MySQL connection before running the application. Do not upload database passwords or private credentials.

## How to Run the Project

1. Install Microsoft Visual Studio with ASP.NET and web development support.
2. Install MySQL Server.
3. Clone or download this repository.
4. Open the `.sln` solution file in Visual Studio.
5. Configure the MySQL database connection in your local configuration.
6. Ensure the required database and tables are created.
7. Build the solution.
8. Run the application using IIS Express.

## Project Screenshots

<img width="1033" height="764" alt="image" src="https://github.com/user-attachments/assets/db9b5ed6-3744-49ea-b788-7bd7b19215e7" />

<img width="1033" height="645" alt="image" src="https://github.com/user-attachments/assets/35c4d9d4-6df0-4696-9e59-6fd9d9eda03d" />

<img width="1033" height="689" alt="image" src="https://github.com/user-attachments/assets/4e45e1c3-7909-484a-ba7f-2668d6c118f9" />

<img width="1033" height="745" alt="image" src="https://github.com/user-attachments/assets/b05acf8b-174b-48d5-a8a5-217d6f35652e" />

<img width="1033" height="729" alt="image" src="https://github.com/user-attachments/assets/0644919f-41f6-44a3-b15c-2c311e2f6f51" />


## Learning Outcomes

Through this project, I explored:

- ASP.NET Web Forms application development.
- C# server-side programming.
- ADO.NET database operations.
- MySQL database connectivity.
- Web Forms validation controls.
- State management using Session, ViewState, Cookies and Cache.
- File upload handling.
- AJAX-based partial-page updates.

## Developer

**Isha Dhruvabal Sawant**

Advanced Web Technology – Integrated Project

## Conclusion

PhishGuard Desk demonstrates the integration of ASP.NET Web Forms, C#, ADO.NET and MySQL to build a practical cybersecurity triage application for phishing incident reporting and management.
