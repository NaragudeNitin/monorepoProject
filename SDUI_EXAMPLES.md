# SDUI Examples

Real-world examples of SDUI screen configurations.

## Example 1: Welcome Screen

A simple welcome screen with title, image, and CTA button.

```json
{
  "screen_id": "welcome_screen",
  "tenant_id": "tenant_123",
  "version": "1.0",
  "components": [
    {
      "id": "title_1",
      "type": "fx_text",
      "props": {
        "text": "Welcome!",
        "size": 32,
        "weight": "bold",
        "align": "center"
      }
    },
    {
      "id": "subtitle_1",
      "type": "fx_text",
      "props": {
        "text": "Get started with our amazing app",
        "size": 16,
        "align": "center"
      }
    },
    {
      "id": "hero_image",
      "type": "fx_image",
      "props": {
        "url": "https://example.com/welcome-hero.jpg",
        "width": 400,
        "height": 300
      }
    },
    {
      "id": "cta_button",
      "type": "fx_button",
      "props": {
        "text": "Get Started"
      },
      "actions": [
        {
          "trigger": "onTap",
          "action": {
            "type": "navigate",
            "payload": {
              "destination": "/dashboard"
            }
          }
        }
      ]
    }
  ]
}
```

## Example 2: Product Card List

A scrollable list of product cards.

```json
{
  "screen_id": "products_list",
  "tenant_id": "tenant_123",
  "version": "1.0",
  "components": [
    {
      "id": "header",
      "type": "fx_text",
      "props": {
        "text": "Our Products",
        "size": 24,
        "weight": "bold"
      }
    },
    {
      "id": "product_1",
      "type": "news_article_card",
      "props": {
        "imageUrl": "https://example.com/product1.jpg",
        "title": "Product 1",
        "description": "Amazing product description here",
        "date": "15 Jan 2025",
        "time": "10:00 AM"
      },
      "actions": [
        {
          "trigger": "onCardTap",
          "action": {
            "type": "navigate",
            "payload": {
              "destination": "/products/1"
            }
          }
        }
      ]
    },
    {
      "id": "product_2",
      "type": "news_article_card",
      "props": {
        "imageUrl": "https://example.com/product2.jpg",
        "title": "Product 2",
        "description": "Another great product",
        "date": "16 Jan 2025",
        "time": "11:00 AM"
      },
      "actions": [
        {
          "trigger": "onCardTap",
          "action": {
            "type": "navigate",
            "payload": {
              "destination": "/products/2"
            }
          }
        }
      ]
    }
  ]
}
```

## Example 3: Dashboard with Multiple Sections

A dashboard with multiple sections using layout components.

```json
{
  "screen_id": "dashboard",
  "tenant_id": "tenant_123",
  "version": "1.0",
  "components": [
    {
      "id": "header_section",
      "type": "column",
      "props": {
        "mainAxisAlignment": "center",
        "crossAxisAlignment": "center"
      },
      "children": [
        {
          "id": "greeting",
          "type": "fx_text",
          "props": {
            "text": "Good Morning!",
            "size": 28,
            "weight": "bold"
          }
        },
        {
          "id": "date",
          "type": "fx_text",
          "props": {
            "text": "January 15, 2025",
            "size": 14,
            "color": "#666666"
          }
        }
      ]
    },
    {
      "id": "stats_row",
      "type": "row",
      "props": {
        "mainAxisAlignment": "spaceEvenly"
      },
      "children": [
        {
          "id": "stat_1",
          "type": "fx_container",
          "props": {
            "color": "#E3F2FD",
            "padding": {
              "top": 16,
              "bottom": 16,
              "left": 16,
              "right": 16
            }
          },
          "children": [
            {
              "id": "stat_1_text",
              "type": "fx_text",
              "props": {
                "text": "150",
                "size": 24,
                "weight": "bold"
              }
            },
            {
              "id": "stat_1_label",
              "type": "fx_text",
              "props": {
                "text": "Total Users",
                "size": 12
              }
            }
          ]
        },
        {
          "id": "stat_2",
          "type": "fx_container",
          "props": {
            "color": "#F3E5F5",
            "padding": {
              "top": 16,
              "bottom": 16,
              "left": 16,
              "right": 16
            }
          },
          "children": [
            {
              "id": "stat_2_text",
              "type": "fx_text",
              "props": {
                "text": "42",
                "size": 24,
                "weight": "bold"
              }
            },
            {
              "id": "stat_2_label",
              "type": "fx_text",
              "props": {
                "text": "Active Now",
                "size": 12
              }
            }
          ]
        }
      ]
    },
    {
      "id": "action_buttons",
      "type": "fx_action_buttons",
      "props": {
        "cancelLabel": "Cancel",
        "approveLabel": "Continue"
      },
      "actions": [
        {
          "trigger": "onApprove",
          "action": {
            "type": "navigate",
            "payload": {
              "destination": "/next"
            }
          }
        }
      ]
    }
  ]
}
```

## Example 4: Form Screen

A form with input fields and submit button.

```json
{
  "screen_id": "contact_form",
  "tenant_id": "tenant_123",
  "version": "1.0",
  "components": [
    {
      "id": "form_title",
      "type": "fx_text",
      "props": {
        "text": "Contact Us",
        "size": 24,
        "weight": "bold"
      }
    },
    {
      "id": "name_field",
      "type": "fx_text_field",
      "props": {
        "label": "Name",
        "hint": "Enter your name"
      }
    },
    {
      "id": "email_field",
      "type": "fx_text_field",
      "props": {
        "label": "Email",
        "hint": "Enter your email"
      }
    },
    {
      "id": "submit_button",
      "type": "fx_button",
      "props": {
        "text": "Submit"
      },
      "actions": [
        {
          "trigger": "onTap",
          "action": {
            "type": "submitForm",
            "payload": {
              "endpoint": "/api/contact",
              "data": {
                "name": "${name_field.value}",
                "email": "${email_field.value}"
              }
            }
          }
        }
      ]
    }
  ]
}
```

## Example 5: News Feed

A news feed with multiple article cards.

```json
{
  "screen_id": "news_feed",
  "tenant_id": "tenant_123",
  "version": "1.0",
  "components": [
    {
      "id": "feed_title",
      "type": "fx_text",
      "props": {
        "text": "Latest News",
        "size": 28,
        "weight": "bold"
      }
    },
    {
      "id": "article_1",
      "type": "news_article_card",
      "props": {
        "imageUrl": "https://example.com/news1.jpg",
        "title": "Breaking: New Feature Released",
        "description": "We're excited to announce a major update to our platform...",
        "date": "15 Jan 2025",
        "time": "09:00 AM"
      },
      "actions": [
        {
          "trigger": "onCardTap",
          "action": {
            "type": "navigate",
            "payload": {
              "destination": "/news/1"
            }
          }
        }
      ]
    },
    {
      "id": "article_2",
      "type": "news_article_card",
      "props": {
        "imageUrl": "https://example.com/news2.jpg",
        "title": "Tips for Better Performance",
        "description": "Learn how to optimize your app's performance...",
        "date": "14 Jan 2025",
        "time": "03:00 PM"
      },
      "actions": [
        {
          "trigger": "onCardTap",
          "action": {
            "type": "openLink",
            "payload": {
              "url": "https://example.com/article/2"
            }
          }
        }
      ]
    }
  ]
}
```

## Example 6: Settings Screen

A settings screen with multiple options.

```json
{
  "screen_id": "settings",
  "tenant_id": "tenant_123",
  "version": "1.0",
  "components": [
    {
      "id": "settings_title",
      "type": "fx_text",
      "props": {
        "text": "Settings",
        "size": 24,
        "weight": "bold"
      }
    },
    {
      "id": "notifications_option",
      "type": "fx_container",
      "props": {
        "padding": {
          "top": 12,
          "bottom": 12,
          "left": 16,
          "right": 16
        }
      },
      "children": [
        {
          "id": "notifications_text",
          "type": "fx_text",
          "props": {
            "text": "Enable Notifications",
            "size": 16
          }
        }
      ],
      "actions": [
        {
          "trigger": "onTap",
          "action": {
            "type": "showDialog",
            "payload": {
              "title": "Notifications",
              "message": "Notification settings updated"
            }
          }
        }
      ]
    },
    {
      "id": "about_option",
      "type": "fx_container",
      "props": {
        "padding": {
          "top": 12,
          "bottom": 12,
          "left": 16,
          "right": 16
        }
      },
      "children": [
        {
          "id": "about_text",
          "type": "fx_text",
          "props": {
            "text": "About",
            "size": 16
          }
        }
      ],
      "actions": [
        {
          "trigger": "onTap",
          "action": {
            "type": "navigate",
            "payload": {
              "destination": "/about"
            }
          }
        }
      ]
    }
  ]
}
```

## Building These Examples

### In Admin Web CRM:

1. **Start Admin Web**: `cd packages/admin_web && flutter run -d chrome`
2. **Create New Screen**: Click components to add them
3. **Edit Properties**: Select each component and edit properties in right panel
4. **Add Actions**: Select components and add actions
5. **Save**: Use screen IDs from examples above

### Testing:

```dart
// Test welcome screen
context.go('/screen/welcome_screen?tenantId=tenant_123');

// Test products list
context.go('/screen/products_list?tenantId=tenant_123');

// Test dashboard
context.go('/screen/dashboard?tenantId=tenant_123');
```

## Tips

1. **Start Simple**: Begin with basic components (text, button, image)
2. **Test Frequently**: Test in mobile app after each major change
3. **Use Layouts**: Use `column` and `row` for complex layouts
4. **Reuse Components**: Create reusable component patterns
5. **Version Control**: Use version numbers for screen updates

