# Guahan Quotes API

A simple Rails 8 API for serving random Guam-themed quotes to the Chrome extension.

## 🚀 Quick Start

### 1. Install Dependencies

```bash
bundle install
```

### 2. Setup Database

```bash
bin/rails db:create db:migrate db:seed
```

This will create the database and seed it with 15 Guam-themed quotes!

### 3. Start the Server

```bash
bin/rails server -p 3000
```

The API will be available at `http://localhost:3000`

## 📡 API Endpoints

### Get a Random Quote

```
GET /quotes/random
```

**Response:**
```json
{
  "content": "Håfa Adai! Welcome to the island of Guam.",
  "author": "Chamorro Greeting"
}
```

### Get All Quotes

```
GET /quotes
```

**Response:**
```json
[
  {
    "id": 1,
    "content": "Håfa Adai! Welcome to the island of Guam.",
    "author": "Chamorro Greeting",
    "created_at": "2025-10-16T20:23:15.123Z",
    "updated_at": "2025-10-16T20:23:15.123Z"
  },
  ...
]
```

### Get a Specific Quote

```
GET /quotes/:id
```

**Response:**
```json
{
  "content": "Keep shipping code, one commit at a time.",
  "author": "CSG Philosophy"
}
```

## 🧪 Test the API

Using curl:

```bash
# Get a random quote
curl http://localhost:3000/quotes/random

# Get all quotes
curl http://localhost:3000/quotes

# Get a specific quote
curl http://localhost:3000/quotes/1
```

Using your browser:
- Visit: http://localhost:3000/quotes/random
- Visit: http://localhost:3000/quotes

## 🔧 Configuration

### CORS Setup

CORS is already configured in `config/initializers/cors.rb` to allow:
- `http://localhost` 
- `chrome-extension://*` (for Chrome extensions)

This allows the Chrome extension to fetch data from this API.

### Database

- **Development**: PostgreSQL
- **Database name**: `guahan_quotes_api_development`

## 📝 Seed Data

The seed file (`db/seeds.rb`) includes 15 quotes featuring:
- Traditional Chamorro greetings
- CSG (Code School of Guam) wisdom
- Pacific Islander values
- Developer humor
- Island-inspired motivation

To re-seed the database:

```bash
bin/rails db:seed
```

## 🎯 For Students

### Adding Your Own Quotes

Edit `db/seeds.rb` and add to the `quotes` array:

```ruby
quotes = [
  { content: "Your quote here", author: "Your Name" },
  # ... more quotes
]
```

Then run:

```bash
bin/rails db:seed
```

### Creating New Endpoints

Want to add more features? Try:
- Filter quotes by author
- Search quotes by keyword
- Add categories or tags
- Create, update, and delete quotes (full CRUD)

## 🐛 Troubleshooting

**Port 3000 already in use?**
```bash
# Kill the process on port 3000
lsof -ti:3000 | xargs kill -9
```

**Database errors?**
```bash
# Reset the database
bin/rails db:drop db:create db:migrate db:seed
```

**CORS errors from Chrome extension?**
- Make sure the Rails server is running
- Check that `config/initializers/cors.rb` is properly configured
- Restart the Rails server after changing CORS settings

## 📚 Resources

- [Rails Guides](https://guides.rubyonrails.org/)
- [Building APIs with Rails](https://guides.rubyonrails.org/api_app.html)
- [rack-cors Documentation](https://github.com/cyu/rack-cors)

---

**Built for Code School of Guam** 🌴 **Si Yu'os Ma'åse'!**
