# Recipes API

This API provides recipes to users.

## Table of Contents
- [Features](#features)
  - [Endpoints](#endpoints)
  - [Fields](#fields)
  - [Optimisation considerations](#optimisation-considerations)
- [Tests](#tests)
- [Project Structure](#project-structure)
- [Local Setup Instructions](#local-setup-instructions)
  - [Prerequisites](#prerequisites)
  - [Setup Steps](#setup-steps)
  - [Debugging](#debugging)
- [Future Improvements](#future-improvements)


## Features

### Endpoints
- `GET /api/v1/recipes/:id` - Returns a specific recipe by ID
- `GET /api/v1/categories` - Returns a list of categories
- `GET /api/v1/categories?category=Seafood` - Returns recipes filtered by category

### Fields
Recipe fields:
- `id` (integer)
- `title` (string)
- `category` (string)
- `area` (string)
- `thumbnail` (string)
- `instructions` (string)
- `tags` (array of strings)
- `ingredients and measures` (array of strings)
- `tags` (string)
- `youtube_link` (string)
- `source` (string)

Category fields:
- `id` (integer)
- `name` (string)
- `thumbnail` (string)
- `description` (string)

Meal fields:
- `id` (integer)
- `meal` (string)
- `thumbnail` (string)

### Optimisation considerations
- This API contains versions to allow us to make changes in the future without breaking existing clients.
- Using a service layer to fetch recipes from the MealDB API allows us to separate concerns and makes it easier to maintain and test the code.
- Pagination is implemented to improve performance and reduce the amount of data sent in each response.


## Tests
I used RSpec for testing. The tests cover the controllers and the API client.

## Project Structure
The project is structured in a way that separates concerns and makes it easy to maintain and scale.

- The controller layer is responsible for handling HTTP requests and responses.
- The integration layer contains the client to interact with the API. Can be expanded to include other APIs in the future.
- The service layer is a wrapper that contains the business logic for fetching recipes from the MealDB API. 
- The model layer represents the data structure of a recipe. We are not persisting data in the database for now, but this layer can be expanded in the future if we decide to store recipes locally.
- The serializer layer is responsible for converting the recipe data into JSON format for the API responses.

```
app/
├── controllers/
│   └── api/
│       └── v1/
│           ├── recipes_controller.rb
│           └── categories_controller.rb
├── integrations/
│   └── meal_db_client.rb
├── services/
│   ├── categories_service.rb
│   └── recipes_service.rb
├── models/
│   ├── recipe.rb
│   ├── category.rb
│   └── meal.rb
└── serializers/
│   ├── category_serializer.rb
│   ├── meal_serializer.rb
│   └── recipe_serializer.rb
```

### Local Setup Instructions

#### Prerequisites
- Ruby 3.3.7 (managed with rbenv)
Run `rbenv local 3.3.7` to set the Ruby version for this project.

- PostgreSQL 15 (or later)

#### Setup Steps

1. **Clone the repository**
   ```bash
   git clone <git@github.com:stef-cruz/recipes_api.git>
   cd recipes_api
   ```

2. **Install PostgreSQL** (if not already installed)
   ```bash
   brew install postgresql@15
   brew services start postgresql@15
   ```

3. **Install Ruby dependencies**
   ```bash
   bundle install
   ```

4. **Set up the database**
   ```bash
   rails db:create
   rails db:migrate
   ```

5. **Start the server**
   ```bash
   rails server
   ```
   The API will be available at `http://localhost:3000`

6. **Run the tests**
   ```bash
   bundle exec rspec
   ```

#### Debugging
- To use `binding.pry` breakpoints, the `pry` gem is already included in the development dependencies
- When running tests, use `bundle exec rspec spec/path/to/spec.rb` to run specific test files

### Future Improvements
- Latency & availability improvements: 
  - Implement caching for API responses to improve performance and reduce the number of requests to the MealDB
- Security:
  - Add authentication and authorisation to restrict access to certain endpoints
- User Experience:
  - Add front end to consume the API and display recipes to users or use Swagger  
- ~~Fix git CI errors~~