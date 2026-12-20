# ACSC384 Lab 9 - Contoso University

This folder contains the Lab 9 ASP.NET Core MVC application. The earlier `MvcMovie` project has been kept unchanged.

## What is included

- Contoso University home page and navigation menu.
- `Student`, `Course` and `Enrollment` models.
- `SchoolContext` configured to use SQLite.
- Database initializer with 8 students, 7 courses and 12 enrollments.
- Database creation and sample-data initialization when the application starts.

The Students, Courses, Instructors and Departments menu items are placeholders at this stage. Their CRUD pages are not part of Lab 9.

## Run the application in GitHub Codespaces

Open a terminal at the repository root and run:

```bash
cd ContosoUniversity
dotnet restore
dotnet build
ASPNETCORE_ENVIRONMENT=Development dotnet run --no-launch-profile --urls http://0.0.0.0:5000
```

Open the forwarded port 5000 in the Codespaces Ports panel.

## Check the SQLite database

Open a second terminal and run:

```bash
cd ContosoUniversity
sqlite3 -readonly ContosoUniversity.db ".tables"
sqlite3 -readonly ContosoUniversity.db "SELECT COUNT(*) FROM Student;"
sqlite3 -readonly ContosoUniversity.db "SELECT COUNT(*) FROM Course;"
sqlite3 -readonly ContosoUniversity.db "SELECT COUNT(*) FROM Enrollment;"
sqlite3 -readonly ContosoUniversity.db "SELECT COUNT(*) FROM Enrollment WHERE Grade IS NULL;"
```

Expected results are 8 students, 7 courses, 12 enrollments and 3 enrollments without a grade.

The database is generated locally by the initializer and should not be committed to GitHub. Restarting the application should not add duplicate sample records.
