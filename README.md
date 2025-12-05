# FynNXT Architecture

A multi-tenant Flutter application architecture with template-based UI customization, designed for scalability and maintainability.

## Overview

This architecture follows a **layered, multi-package structure** that separates concerns and enables:
- **Multi-tenancy**: Support for different tenant configurations and themes
- **Template-based UI**: Pluggable UI templates that can be swapped at runtime
- **Clean Architecture**: Clear separation between network, business logic, and presentation layers
- **Dependency Injection**: Lightweight controller handler for managing dependencies
- **Reusability**: Shared packages consumed by the main application

## Architecture Layers

The project is organized into multiple packages following a layered architecture pattern:

```
┌─────────────────────────────────────┐
│         Main App (Orchestration)    │
│  - Routing & Navigation             │
│  - Template Registry                │
│  - Middleware (Auth, Tenant, etc.)  │
│  - App Initialization               │
└─────────────────────────────────────┘
            │
    ┌───────┴───────┬───────────────┐
    │               │               │
┌───▼────┐    ┌─────▼─────┐   ┌─────▼────┐
│ Core   │    │ Templates │   │ Themes   │
│ App    │    │ (UI)      │   │          │
│        │    │           │   │          │
│ - Controllers│ - Screens│   │ - Themes │
│ - State     │ - Widgets│   │ - Factory│
│ - Mixins    │ - Routes │   │          │
└───┬────┘    └──────────┘   └──────────┘
    │
┌───▼──────────────┐
│  Service Layer   │
│                  │
│ - Repositories   │
│ - Services       │
│ - Domain Models  │
└───┬──────────────┘
    │
┌───▼──────────────┐
│  Network Layer   │
│                  │
│ - HTTP Client    │
│ - GraphQL Client │
│ - Interceptors   │
│ - API Endpoints  │
└──────────────────┘
```

### 1. Network Layer (`network_layer/`)

**Purpose**: Low-level networking and API communication.

**Key Components**:
- **HTTP Client**: Dio-based HTTP client with interceptors
- **GraphQL Client**: GraphQL client with interceptors
- **Interceptors**: Auth, logging, error handling, and mock API interceptors
- **API Classes**: API endpoint definitions (e.g., `TabsAPI`)
- **Error Handling**: Network exceptions and error handlers
- **Configuration**: Environment, endpoints, and network config

**Dependencies**: `dio`, `meta`

### 2. Service Layer (`service_layer/`)

**Purpose**: Business logic and domain models.

**Key Components**:
- **Repositories**: Data access abstraction (e.g., `TabsRepository`)
- **Services**: Business logic services (Auth, User, Tenant, Theme, Template)
- **Models**: Domain models and data transfer objects
- **API Interfaces**: REST and GraphQL API abstractions

**Dependencies**: `network_layer`, `meta`

### 3. Core App (`core_app/`)

**Purpose**: Application core logic, state management, and shared controllers.

**Key Components**:
- **Controllers**: Business logic controllers (Base, Auth, Tabs, Tenant, Theme, Template)
- **State**: Application state classes (App, Auth, Tabs, Tenant, Theme)
- **Mixins**: Reusable mixins (Error Handling, Loading, Validation)
- **Providers**: Dependency providers for controllers and services
- **Utils**: Utility classes (Logger, Date Utils, String Utils)
- **Business Logic**: Internal and business logic modules

**Dependencies**: `service_layer`, `meta`

### 4. Templates (`default_template/`, `template_1/`, `template_2/`, `template_3/`)

**Purpose**: Pluggable UI/UX implementations that can be swapped.

**Key Components**:
- **Screens**: Screen implementations (Auth, Home, Profile, Settings)
- **Widgets**: Reusable UI components (Common, Layout, Navigation)
- **Config**: Template-specific configuration and routes
- **Template Implementation**: Implements `AppTemplate` interface
- **Dynamic Navigation (template_1)**: A `NavigationService` mimics a backend API and feeds the top navigation bar so routes, labels, and icons can be updated remotely. When the service fails or is still loading, a baked-in fallback list keeps the shell usable.

**Dependencies**: `main_app`, `core_app`, `flutter`, `meta`

### Route Generation & Navigation

- **Annotations live in `core_app/lib/src/annotations.dart`**. Templates mark screens and shells with decorators like `@Home`, `@Notification`, `@HomeShell`.
- **Source generator lives in `core_app/lib/src/generators/route_generator.dart`**. It scans every template package, builds route metadata (imports, builders, shell widgets), and writes `main_app/lib/generated/routes_index.g.dart`.
- **Runtime glue is handled by `RouteRegistrar`** (exported from `core_app`). The generated file registers every template map and a fallback template (`template_default` alias). `RouteRegistrar` then exposes `setActiveTemplate`, `getHomeShell`, `listRoutes`, and `onGenerateRoute`.
- **Build commands**: run `melos bootstrap` once, then `melos run gen` (which wraps `melos exec --depends-on build_runner -- flutter pub run build_runner build --delete-conflicting-outputs`) whenever annotations change.
- **Fallback behavior**: If a route is missing inside the active template, `RouteRegistrar` automatically merges in the same route from `template_default`, so navigation keeps working even when a template only overrides a subset of screens.

### 5. Main App (`main_app/`)

**Purpose**: Application orchestration, routing, and initialization.

**Key Components**:
- **App Initializer**: Sets up controllers, routing, and dependencies
- **Routing**: GoRouter configuration, route guards, and observers
- **Middleware**: Auth, tenant, and template middleware
- **Template Registry**: Manages template registration and selection
- **Theme System**: Theme factory, resolver, and handler
- **Controller Handler**: Dependency injection container

**Dependencies**: `core_app`, `default_template`, `go_router`, `flutter`, `meta`

## Key Patterns

### 1. Dependency Injection

The `ControllerHandler` provides a lightweight dependency injection container:

```dart
// Register a factory (lazy initialization)
controllerHandler.registerFactory('tabs', () {
  final tabsRepo = TabsRepository();
  return TabsController(repository: tabsRepo);
});

// Get or create by key
final controller = controllerHandler.getOrCreateByKey<TabsController>('tabs');
```

**Benefits**:
- Lazy initialization (controllers created only when needed)
- Lifecycle management (can dispose controllers when done)
- Testability (easy to mock dependencies)

### 2. Template Pattern

Templates implement the `AppTemplate` interface and can be registered:

```dart
class DefaultTemplate implements AppTemplate {
  @override
  String get name => 'default_template';
  
  @override
  Map<String, dynamic> get routes => { '/': 'HomeScreen' };
}
```

**Use Cases**:
- Different UI/UX for different clients
- A/B testing different designs
- White-label applications

### 3. Repository Pattern

Repositories abstract data access:

```dart
class TabsRepository {
  final TabsAPI _api;
  
  Future<List<WalletTab>> getTabs() async {
    return await _api.fetchTabs();
  }
}
```

**Benefits**:
- Separation of concerns
- Easy to mock for testing
- Can switch data sources (API, cache, local DB) transparently

### 4. Controller-View Pattern

Controllers manage business logic and state, views handle UI:

```dart
class TabsController extends BaseController {
  final TabsRepository repository;
  TabsState _state = TabsState.initial();
  
  Future<void> loadTabs() async {
    // Business logic here
    _state = TabsState.loading();
    // ... fetch data
    _state = TabsState.loaded(tabs);
  }
}
```

### 5. Interceptor Chain

Network layer uses interceptors for cross-cutting concerns:

```
Request → Auth Interceptor → Logging Interceptor → Error Interceptor → API
Response ← Auth Interceptor ← Logging Interceptor ← Error Interceptor ← API
```

## Data Flow

1. **UI Action** → User interacts with screen
2. **Controller** → Screen calls controller method
3. **Repository** → Controller calls repository method
4. **Service/API** → Repository calls service or API
5. **Network Layer** → HTTP/GraphQL request through interceptors
6. **Response** → Data flows back through the same layers
7. **State Update** → Controller updates state
8. **UI Update** → Screen rebuilds with new state

## Multi-Tenancy

The architecture supports multi-tenancy through:

1. **Tenant Configuration**: `tenant_config_map.dart` maps tenant IDs to configurations
2. **Tenant Middleware**: Routes requests based on tenant context
3. **Theme System**: Different themes per tenant
4. **Template Selection**: Different templates per tenant (if needed)

## Setup & Usage

### Adding a New Controller

1. Create controller in `core_app/lib/src/controllers/`
2. Register factory in `main_app/lib/src/app_initializer.dart`:

```dart
controllerHandler.registerFactory('myFeature', () {
  final repo = MyRepository();
  return MyController(repository: repo);
});
```

3. Use in screens via `controllerHandler.getOrCreateByKey<MyController>('myFeature')`

### Adding a New Template

1. Create template package (e.g., `template_4/`)
2. Implement `AppTemplate` interface
3. Add screens, widgets, and configuration
4. Register in main app:

```dart
TemplateRegistry.register(MyTemplate());
```

### Adding a New API Endpoint

1. Add endpoint in `network_layer/lib/src/config/endpoints.dart`
2. Create API class in `network_layer/lib/src/api/`
3. Create repository in `service_layer/lib/src/repositories/`
4. Use repository in controller

## Package Dependencies

```
main_app
├── core_app
│   └── service_layer
│       └── network_layer
└── default_template
    ├── main_app
    └── core_app
```

## Development Guidelines

1. **Keep layers independent**: Higher layers can depend on lower layers, but not vice versa
2. **Use interfaces**: Abstract dependencies for better testability
3. **Single Responsibility**: Each package has a clear, single purpose
4. **Lazy Loading**: Use factories for controllers to enable lazy initialization
5. **Error Handling**: Handle errors at appropriate layers (network → service → controller → UI)

## Benefits

- ✅ **Separation of Concerns**: Clear boundaries between layers
- ✅ **Reusability**: Packages can be shared across projects
- ✅ **Testability**: Easy to mock dependencies and test in isolation
- ✅ **Scalability**: Easy to add new features, templates, or tenants
- ✅ **Maintainability**: Clear structure makes code easy to navigate and modify
- ✅ **Flexibility**: Template system allows UI customization without core changes
