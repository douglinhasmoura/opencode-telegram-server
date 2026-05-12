---
name: nestjs-backend
description: NestJS + Prisma + TypeScript backend engineering standards. Enforces clean architecture, strict typing, DB performance, and production-grade code.
---

# NestJS Backend Standards

Production-grade backend engineering for NestJS/Prisma/TypeScript projects.

## When to Use This Skill

Use when working on:

- NestJS projects with Prisma ORM
- TypeScript backend APIs
- Database schema design
- Any backend code in this project

---

# 1. Controllers Must Be Thin

Controllers only handle request validation, routing, response formatting.

```ts
@Controller("users")
export class UsersController {
  constructor(private readonly usersService: UsersService) {}

  @Post()
  create(@Body() dto: CreateUserDto) {
    return this.usersService.create(dto);
  }
}
```

**Never**: access Prisma or database directly in controllers.

---

# 2. Business Logic In Services

All domain logic belongs in services. Services must contain business rules.

**Never** write business logic in controllers.

---

# 3. Strong Typing - Never Use `any`

```ts
interface CreateUserDTO {
  name: string
  email: string
}

async create(dto: CreateUserDTO): Promise<User>
```

- Never use `any`
- Always type function parameters
- Always type return values
- Use interfaces/types for objects

---

# 4. Use DTOs For Input Validation

Never accept raw objects from request bodies.

```ts
export class CreateUserDto {
  @IsString()
  @IsEmail()
  email: string;
}
```

Controllers must never receive raw objects.

---

# 5. Dependency Injection

All dependencies must use NestJS DI.

```ts
constructor(private prisma: PrismaService) {}
```

**Never**: `const prisma = new PrismaClient()`

---

# 6. Use Modules Properly

```
users/
  users.module.ts
  users.controller.ts
  users.service.ts
  dto/
  entities/
```

Each domain has its own module.

---

# 7. Use Repository Pattern

Architecture: controller → service → repository → database

Services should not directly write queries.

---

# 8. Proper Error Handling

```ts
throw new NotFoundException("User not found");
```

**Never**: `throw new Error("failed")`

---

# 9. No Business Logic in Controllers

Controllers must only:

- receive request
- validate DTO
- call service
- return response

---

# 10. Service Layer Handles Logic

```ts
async create(dto: CreateUserDTO): Promise<User> {
  return this.userRepository.create(dto)
}
```

---

# 11. Proper Naming

```ts
const users = await userRepository.findAll();
```

**Never**: `const d = await repo.find()`

---

# 12. Avoid Large Functions

Functions should stay under **30 lines**. Split responsibilities when growing.

---

# 13. Explicit Return Types

```ts
async create(dto: CreateUserDTO): Promise<User>
```

---

# 14. Async/Await Only

```ts
await repo.find();
```

**Never**: `.then()` with async.

---

# 15. Prefer Composition

Avoid overly complex inheritance. Prefer small focused services.

---

# TypeScript Strict Rules

---

# 16. Always Type Function Parameters

```ts
function update(user: UpdateUserDto);
```

---

# 17. Always Type Return Values

```ts
async function findUser(id: string): Promise<User>;
```

---

# 18. Avoid Implicit Any

All variables must have explicit types when inference is unclear.

---

# 19. Use Enums For Fixed Values

```ts
enum OrderStatus {
  PENDING,
  PAID,
}
```

---

# 20. Use Utility Types

Prefer `Partial`, `Pick`, `Omit`.

---

# Prisma Schema Architecture

---

# 21. No JSON Fields For Structured Data

```prisma
model Order {
  id    String @id
  items OrderItem[]
}

model OrderItem {
  id      String @id @default(uuid())
  orderId String
  order   Order  @relation(fields: [orderId], references: [id])
}
```

**Never** store structured data in JSON.

---

# 22. Always Model Proper Relations

```prisma
model Post {
  id     String @id @default(uuid())
  userId String
  user   User @relation(fields: [userId], references: [id])
}
```

---

# 23. Use UUID For IDs

```prisma
id String @id @default(uuid())
```

Avoid auto-increment in distributed systems.

---

# 24. Always Add Indexes For Foreign Keys

```prisma
model Post {
  userId String
  user   User @relation(fields: [userId], references: [id])

  @@index([userId])
}
```

---

# 25. Use Enums For Controlled Values

```prisma
enum OrderStatus {
  PENDING
  PAID
  CANCELLED
}
```

---

# 26. Always Use createdAt and updatedAt

```prisma
createdAt DateTime @default(now())
updatedAt DateTime @updatedAt
```

---

# 27. Avoid Nullable Fields When Possible

Nullable creates inconsistent data.

---

# 28. Normalize Data

Avoid duplicated data across tables.

---

# 29. Use Join Tables For Many-to-Many

```prisma
model UserRole {
  userId String
  roleId String

  user User @relation(fields: [userId], references: [id])
  role Role @relation(fields: [roleId], references: [id])

  @@id([userId, roleId])
}
```

---

# 30. Avoid Overloaded Tables

Tables should represent a single concept.

---

# 31. Always Define Cascades Explicitly

```prisma
user User @relation(fields: [userId], references: [id], onDelete: Cascade)
```

---

# 32. Use Composite Indexes When Needed

```prisma
@@index([userId, createdAt])
```

---

# Prisma Query Patterns

---

# 33. Avoid N+1 Queries

**Never** query inside loops.

```ts
await prisma.user.findMany({
  include: { posts: true },
});
```

---

# 34. Prefer `select` Over Fetching Entire Rows

```ts
await prisma.user.findMany({
  select: { id: true, name: true },
});
```

---

# 35. Use `include` Only When Necessary

```ts
await prisma.user.findMany({
  include: {
    posts: { select: { id: true, title: true } },
  },
});
```

---

# 36. Use Pagination For Large Queries

```ts
await prisma.user.findMany({
  take: 20,
  skip: 0,
});
```

---

# 37. Prefer Cursor Pagination

```ts
await prisma.user.findMany({
  take: 20,
  cursor: { id: lastId },
});
```

---

# 38. Always Use Transactions For Multi-Step Writes

```ts
await prisma.$transaction([
  prisma.user.create({ data: user }),
  prisma.profile.create({ data: profile }),
]);
```

---

# 39. Use Interactive Transactions For Complex Logic

```ts
await prisma.$transaction(async (tx) => {
  const user = await tx.user.create({ data });
  await tx.profile.create({ data: { userId: user.id } });
});
```

---

# 40. Avoid Overfetching Relations

Never load large nested graphs unnecessarily.

---

# 41. Always Filter Queries Explicitly

```ts
await prisma.order.findMany({
  where: { userId },
});
```

**Never**: fetch full tables.

---

# 42. Use Aggregations Instead of Manual Counting

```ts
await prisma.post.count();
```

---

# 43. Prefer `upsert` When Appropriate

```ts
await prisma.user.upsert({
  where: { email },
  create: data,
  update: {},
});
```

---

# 44. Batch Writes When Possible

```ts
await prisma.product.createMany({
  data: items,
});
```

---

# 45. Use `updateMany` and `deleteMany` Carefully

```ts
await prisma.user.deleteMany({
  where: { inactive: true },
});
```

---

# Database Performance

---

# 46. Always Index Foreign Keys

Foreign keys in joins must have indexes.

---

# 47. Index Frequently Queried Fields

```prisma
model Order {
  status OrderStatus

  @@index([status])
}
```

---

# 48. Use Composite Indexes For Common Query Patterns

```prisma
@@index([userId, createdAt])
```

---

# 49. Avoid Full Table Scans

Always filter queries using indexed fields.

---

# 50. Always Paginate Large Queries

Never return unbounded datasets.

---

# 51. Prefer Cursor Pagination At Scale

Offset becomes slow for large tables.

---

# 52. Avoid Large Payloads

Use `select` when possible.

---

# 53. Prefer Batch Operations

```ts
await prisma.product.createMany({
  data: items,
});
```

---

# 54. Use Aggregations Instead of Loading Data

```ts
await prisma.user.count();
```

---

# 55. Avoid Overly Large Relations

Do not load deeply nested relational graphs unnecessarily.

---

# 56. Schema Must Consider Query Patterns

Think about filters, joins, pagination, aggregation before designing tables.

---

# 57. Prefer UUID But Keep Index Awareness

UUIDs require proper indexing.

---

# 58. Avoid Giant Tables With Multiple Responsibilities

Tables should represent a single domain concept.

---

# 59. Think Like a Database Engine

Generated code must consider:

- index usage
- query filtering
- payload size
- join cost
- dataset size

---

# API REST Design

---

# 60. Use Resource-Based Routes

```
POST /users
GET /users
GET /users/:id
```

**Never**: `/createUser`, `/getUsers`

---

# 61. Use Proper HTTP Methods

- GET: read
- POST: create
- PATCH: update
- DELETE: remove

---

# 62. Use Proper Status Codes

- 200 OK
- 201 Created
- 204 No Content
- 400 Bad Request
- 404 Not Found

---

# 63. Use Pagination For Lists

```
GET /users?page=1&limit=20
```

---

# 64. Use Consistent Response Structure

```json
{
  "data": {},
  "meta": {}
}
```

---

# 65. Avoid Deeply Nested Routes

```
/users/:userId/posts/:postId/comments/:commentId
```

Prefer simpler routes when possible.

---

# 66. Use Validation

All inputs validated using DTOs and validation pipes.

---

# 67. Use Clear Naming

Use nouns instead of verbs.

---

# Notes

- This skill combines TypeScript strict, Prisma schema/query architecture, NestJS clean architecture, database performance, and API REST best practices.
- Always apply `npm run prisma:generate` after schema changes.
- Always run build after changes: `npm run build`.
