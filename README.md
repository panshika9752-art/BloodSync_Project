# BloodSync — Blood Donation Management System

BloodSync is a web application that connects blood donors, hospitals, and administrators on one platform. Donors can register themselves, hospitals can request blood units, and the admin can manage donors, blood requests, and available blood stock.

## Features

- **Donor registration** — donors can register with their details and blood group
- **Hospital blood requests** — hospitals can submit requests for required blood units
- **Admin dashboard** — secure admin login with an overview of the system
- **Manage donors** — view and manage registered blood donors
- **Manage blood requests** — track and update hospital blood requests
- **Blood stock management** — maintain and update available blood units by blood group
- **Form validation** — client-side validation using JavaScript

## Tech Stack

- **Backend:** Java, Servlets, JSP, JDBC
- **Frontend:** HTML, CSS, JavaScript
- **Database:** MySQL
- **Server:** Apache Tomcat 10.1
- **IDE:** Eclipse
- **Architecture:** DAO pattern with POJO classes

## Project Structure

```
BloodSync/
├── database/
│   └── bloodsync.sql        # Database schema
└── src/main/
    ├── java/in/bloodsync/
    │   ├── dao/             # Database operations
    │   ├── dbutil/          # Database connection utilities
    │   ├── pojo/            # Model classes
    │   └── servlet/         # Controllers
    └── webapp/
        ├── css/             # Stylesheets
        ├── images/          # Images
        ├── Javascript/      # Client-side validation
        ├── jsp/             # JSP pages
        └── WEB-INF/web.xml  # Deployment descriptor
```

## Database

The MySQL database contains three main tables:

- `blood_donors` — registered donor information
- `blood_requests` — blood requests raised by hospitals
- `blood_stock` — available blood units

## How to Run Locally

1. Clone this repository:
   ```bash
   git clone https://github.com/panshika9752-art/BloodSync_Project.git
   ```
2. Import the `BloodSync` folder into Eclipse as a Dynamic Web Project.
3. Create a MySQL database and import `BloodSync/database/bloodsync.sql`.
4. Open `BloodSync/src/main/webapp/WEB-INF/web.xml` and update the database `url`, `username`, and `password` values with your local MySQL credentials. Also set your own `admin_email` and `admin_password`.
5. Configure Apache Tomcat 10.1 in Eclipse.
6. Run the project on the Tomcat server and open it in your browser.

## Author

**Anshika Patel** — B.Tech CSE (AI & ML), OIST Bhopal

GitHub: [@panshika9752-art](https://github.com/panshika9752-art)
