# API Integration and JSON Processing

## 1. Introduction

This exercise demonstrates how to access REST APIs using the Linux command line, retrieve JSON data using curl, and process responses using jq.

Two public APIs were used:
- GitHub REST API
- JSONPlaceholder API

## 2. GitHub REST API

The GitHub REST API provides publicly available information about GitHub users, including their profiles, repositories, and followers.

### Request

```bash
curl https://api.github.com/users/anjalivaishnav-coder > API/github_profile.json
```

The response was saved in `github_profile.json`.

### Extracting Information with jq

```bash
cat API/github_profile.json | jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}'
```

The `jq` command extracts selected fields:
- `name`: Display name of the GitHub user
- `repos`: Number of public repositories
- `followers`: Number of followers
- `joined`: Account creation date

## 3. JSONPlaceholder API

JSONPlaceholder is a free sample REST API used for learning and testing.

### Request

```bash
curl https://jsonplaceholder.typicode.com/posts > API/sample_posts.json
```

The response was saved in `sample_posts.json`.

### Counting JSON Records

```bash
cat API/sample_posts.json | jq length
```

The command returned **100**, indicating that the response contained 100 sample posts.

## 4. HTTP Status Code Testing

HTTP status codes describe the result of an HTTP request.

### Successful Request

```bash
curl -s -o /dev/null -w "%{http_code}\n" https://api.github.com/users/anjalivaishnav-coder
```

Result: `200` — The requested GitHub user was found.

### Unsuccessful Request

```bash
curl -s -o /dev/null -w "%{http_code}\n" https://api.github.com/users/this-user-does-not-exist-12345
```

Result: `404` — The requested user could not be found.

## 5. Tools and Concepts Learned

- **curl:** Sends HTTP requests and retrieves API responses.
- **jq:** Parses JSON and extracts selected information.
- **REST API:** Allows applications to communicate through HTTP requests.
- **JSON:** A format for storing and exchanging structured data.
- **HTTP status codes:** Help identify whether a request succeeded or failed.

## 6. Conclusion

Through this exercise, I learned how to retrieve data from public REST APIs, save responses as JSON files, extract information using jq, count JSON records, and check HTTP status codes. These concepts are useful when building applications that communicate with external services.
