# MVC-Lab4 — ACSC384 ASP.NET Core MVC

This repository contains the ASP.NET Core MVC work for Labs 4–7, using .NET 10 and GitHub Codespaces.

## Lab 4 — Controllers and routing
- ASP.NET Core MVC project in `MvcMovie`.
- Home controller routes and conventional routing.
- Welcome action accepts query-string values.

## Lab 5 — Razor views and layouts
- `HomeController` returns Razor views.
- `Views/Home/Index.cshtml` and `Welcome.cshtml`.
- Shared navigation and footer in `Views/Shared/_Layout.cshtml`.
- `ViewData` passes the welcome message and repeat count to Razor.

## Lab 6 — Models and Entity Framework Core
- `Models/Movie.cs` defines Id, Title, ReleaseDate, Genre and Price.
- `Data/MvcMovieContext.cs` maps Movie records to SQLite.
- `MoviesController` provides Create, Read, Update and Delete actions.
- `Views/Movies` contains Index, Create, Edit, Details and Delete.
- SQLite connection string: `Data Source=MvcMovie.db`.

## Lab 7 — Working with the database
- `Models/SeedData.cs` inserts the four supplied movies when the Movie table is empty.
- `Display(Name = "Release Date")` and `DataType(DataType.Date)` improve the field label and date rendering.
- Edit uses GET to load the movie and POST to validate and save it.
- Form Tag Helpers generate form actions, hidden movie IDs and antiforgery tokens.
- Validation Tag Helpers show field and model errors.

## Run in GitHub Codespaces

From the repository root:

```bash
bash setup-lab7.sh
```

The script restores packages, builds, installs the EF Core 10 CLI tool if needed, creates `InitialCreate` if no migration exists, and applies the migration to the SQLite database.

Then:

```bash
cd MvcMovie
dotnet run --no-launch-profile --urls http://0.0.0.0:5000
```

Open port 5000 in the Codespaces Ports tab and visit:
- `/` — Home
- `/Home/Welcome?name=Rick&numTimes=4` — Welcome list
- `/Movies` — Movie records
- `/Movies/Create` — Add a movie

## Lab 7 verification

A new/empty database is seeded with:

| Title | Release date | Genre | Price |
|---|---|---|---:|
| When Harry Met Sally | 1989-02-12 | Romantic Comedy | 7.99 |
| Ghostbusters | 1984-03-13 | Comedy | 8.99 |
| Ghostbusters 2 | 1986-02-23 | Comedy | 9.99 |
| Rio Bravo | 1959-04-15 | Western | 3.99 |

Edit Ghostbusters and change its price to 10.49. Check that the list updates, then test invalid date input and confirm validation is shown. Restore valid values afterward.

## Commit the completed lab

Run from the repository root after verification:

```bash
git status
git add .
git diff --cached --stat
git commit -m "Complete Lab 7 seed data and MVC editing"
git push origin lab7-completion
```

The supplied solution branch is `lab7-completion`; create a pull request or merge it after reviewing the diff. Do not commit the local SQLite database. Migration source files should be committed.

## Lab 9 — Contoso University

The separate `ContosoUniversity` project follows the ACSC384 Lab 9 guide. It includes the Home page and navigation, Student/Course/Enrollment models, an Entity Framework Core SQLite context, and the sample database initializer.

See [README-Lab9.md](README-Lab9.md) for run instructions and database verification. The original `MvcMovie` project for Labs 4–7 is kept separate and unchanged.

