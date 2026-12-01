# Week 15: Flutter Navigation & Forms - Route Map

## Screen Flow Diagram

```
┌─────────────────────────────────────────────────────────────────────────┐
│                         SCREEN 1: FORM SCREEN                           │
│                         Route: /                                        │
│  ┌─────────────────────────────────────────────────────────────────┐   │
│  │  FormScreen                                                     │   │
│  │  ┌─────────────────────────────────────────────────────────┐   │   │
│  │  │ GlobalKey<FormState> _formKey                           │   │   │
│  │  ├─────────────────────────────────────────────────────────┤   │   │
│  │  │ TextFormField: Full Name                                │   │   │
│  │  │   - validator: _validateName (non-blank required)       │   │   │
│  │  │   - controller: _nameController                         │   │   │
│  │  ├─────────────────────────────────────────────────────────┤   │   │
│  │  │ TextFormField: Email Address                            │   │   │
│  │  │   - validator: _validateEmail (@ and domain required)   │   │   │
│  │  │   - controller: _emailController                        │   │   │
│  │  ├─────────────────────────────────────────────────────────┤   │   │
│  │  │ ElevatedButton: Submit                                  │   │   │
│  │  │   - onPressed: _submitForm()                            │   │   │
│  │  └─────────────────────────────────────────────────────────┘   │   │
│  └─────────────────────────────────────────────────────────────────┘   │
│                                                                         │
│  _submitForm()                                                          │
│  ├── _formKey.currentState!.validate()  ──✗──> Show error messages    │
│  └── ✓ ──> Navigator.pushNamed(context, '/confirmation',              │
│                                 arguments: FormData(name, email))      │
└─────────────────────────────────────────────────────────────────────────┘
                                    │
                                    ▼
                    ┌───────────────────────────────┐
                    │  Navigator.pushNamed()        │
                    │  Route: '/confirmation'       │
                    │  Arguments: FormData          │
                    └───────────────────────────────┘
                                    │
                                    ▼
┌─────────────────────────────────────────────────────────────────────────┐
│                      SCREEN 2: CONFIRMATION SCREEN                      │
│                      Route: /confirmation                               │
│  ┌─────────────────────────────────────────────────────────────────┐   │
│  │  ConfirmationScreen                                             │   │
│  │  ┌─────────────────────────────────────────────────────────┐   │   │
│  │  │ Read arguments:                                         │   │   │
│  │  │ FormData formData = ModalRoute.of(context)!.settings.   │   │   │
│  │  │     arguments as FormData                                │   │   │
│  │  ├─────────────────────────────────────────────────────────┤   │   │
│  │  │ Display:                                                │   │   │
│  │  │   • Full Name: {formData.name}                          │   │   │
│  │  │   • Email Address: {formData.email}                     │   │   │
│  │  ├─────────────────────────────────────────────────────────┤   │   │
│  │  │ OutlinedButton: Back to Form                            │   │   │
│  │  │   - onPressed: () => Navigator.pop(context)             │   │   │
│  │  └─────────────────────────────────────────────────────────┘   │   │
│  └─────────────────────────────────────────────────────────────────┘   │
│                                                                         │
│  Navigator.pop(context)  ──────────────────────────────────────────►  │
└─────────────────────────────────────────────────────────────────────────┘
                                    │
                                    ▼
                    ┌───────────────────────────────┐
                    │  Navigator.pop()              │
                    │  Returns to Form Screen       │
                    │  (preserves form state)       │
                    └───────────────────────────────┘
```

## Route Configuration

```dart
MaterialApp(
  title: 'Week 15 Navigation & Forms',
  theme: ThemeData(
    primarySwatch: Colors.blue,
    useMaterial3: true,
  ),
  initialRoute: '/',
  routes: {
    '/': (context) => const FormScreen(),
    '/confirmation': (context) => const ConfirmationScreen(),
  },
)
```

## Key Components

| Component | Purpose |
|-----------|---------|
| `GlobalKey<FormState>` | Manages form state and triggers validation |
| `TextFormField` | Input fields with built-in validation support |
| `TextEditingController` | Controls and retrieves text input values |
| `Navigator.pushNamed()` | Navigates to named route with arguments |
| `Navigator.pop()` | Returns to previous screen |
| `ModalRoute.of(context)!.settings.arguments` | Receives passed route arguments |
| `FormData` class | Typed container for passing name & email |

## Validation Rules

| Field | Rule | Error Message |
|-------|------|---------------|
| Full Name | Non-blank (trimmed) | "Please enter your full name" |
| Email | Non-blank + contains `@` and `.` (domain) | "Please enter a valid email address (e.g., user@domain.com)" |

## Navigation Flow Summary

1. **App starts** → `initialRoute: '/'` → `FormScreen`
2. **User fills form** → Enters name and email
3. **User taps Submit** → `_formKey.currentState!.validate()` runs
   - Invalid → Shows field-specific error messages, stays on FormScreen
   - Valid → `Navigator.pushNamed('/confirmation', arguments: FormData)`
4. **ConfirmationScreen** → Reads `FormData` from route arguments, displays values
5. **User taps Back** → `Navigator.pop(context)` → Returns to FormScreen (form data preserved)