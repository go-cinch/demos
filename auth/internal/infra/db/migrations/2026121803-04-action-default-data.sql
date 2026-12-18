-- +migrate Up
-- Final action definitions. Codes remain stable assignment identities; words and
-- multilingual action keys identify each scope:operation:module:resource.
-- Binding-backed actions resolve their UI and endpoints from the current resource catalog on read.
INSERT INTO t_action (action_group, code, word, config) VALUES
    ('admin:system:high-risk', 'X686GVFP', 'admin:all:system:all', $json${
    "bindings": [
        {
            "operation": "*",
            "feature_keys": [],
            "resource_key": "admin:high-risk:all"
        }
    ],
    "permission_scope": "*"
}$json$::JSONB),
    ('admin:system:default', 'H2SA5AHW', 'admin:default:system:default', $json${
    "builtin": "default",
    "feature_keys": [
        "admin:account:profile:default-access",
        "admin:msg:inbox:default-access",
        "admin:default:session:access"
    ],
    "resource_keys": [
        "admin:account:profile",
        "admin:msg:inbox",
        "admin:default:session",
        "admin:dashboard:overview"
    ]
}$json$::JSONB),
    ('admin:dashboard:overview', 'JYHQMDJF', 'admin:read:dashboard:overview', $json${
    "bindings": [
        {
            "operation": "read",
            "feature_keys": [],
            "resource_key": "admin:dashboard:overview"
        }
    ]
}$json$::JSONB),
    ('admin:system:user', '84SC9FFB', 'admin:read:system:user', $json${
    "bindings": [
        {
            "operation": "read",
            "feature_keys": [
                "admin:system:user:query",
                "admin:system:user:reset-query",
                "admin:system:user:refresh",
                "admin:system:user:view-detail"
            ],
            "resource_key": "admin:system:user"
        }
    ]
}$json$::JSONB),
    ('admin:system:user', 'S4PFWHBF', 'admin:create:system:user', $json${
    "bindings": [
        {
            "operation": "create",
            "feature_keys": [
                "admin:system:user:create"
            ],
            "resource_key": "admin:system:user"
        }
    ]
}$json$::JSONB),
    ('admin:system:user', 'WPTP7JNS', 'admin:update:system:user', $json${
    "bindings": [
        {
            "operation": "update",
            "feature_keys": [
                "admin:system:user:edit",
                "admin:system:user:approve",
                "admin:system:user:lock",
                "admin:system:user:unlock",
                "admin:system:user:reset-totp",
                "admin:system:user:reset-password"
            ],
            "resource_key": "admin:system:user"
        }
    ]
}$json$::JSONB),
    ('admin:system:user', 'D8E7XGH5', 'admin:delete:system:user', $json${
    "bindings": [
        {
            "operation": "delete",
            "feature_keys": [
                "admin:system:user:delete",
                "admin:system:user:delete-selected"
            ],
            "resource_key": "admin:system:user"
        }
    ]
}$json$::JSONB),
    ('admin:system:user-group', 'HG65BEQL', 'admin:read:system:user-group', $json${
    "bindings": [
        {
            "operation": "read",
            "feature_keys": [
                "admin:system:user-group:query",
                "admin:system:user-group:reset-query",
                "admin:system:user-group:refresh",
                "admin:system:user-group:view-detail",
                "admin:system:user-group:view-members"
            ],
            "resource_key": "admin:system:user-group"
        }
    ]
}$json$::JSONB),
    ('admin:system:user-group', '5DM6K4N7', 'admin:create:system:user-group', $json${
    "bindings": [
        {
            "operation": "create",
            "feature_keys": [
                "admin:system:user-group:create"
            ],
            "resource_key": "admin:system:user-group"
        }
    ]
}$json$::JSONB),
    ('admin:system:user-group', 'C8AYYCBG', 'admin:update:system:user-group', $json${
    "bindings": [
        {
            "operation": "update",
            "feature_keys": [
                "admin:system:user-group:edit",
                "admin:system:user-group:add-members",
                "admin:system:user-group:remove-members"
            ],
            "resource_key": "admin:system:user-group"
        }
    ]
}$json$::JSONB),
    ('admin:system:user-group', 'K4QWNAV8', 'admin:delete:system:user-group', $json${
    "bindings": [
        {
            "operation": "delete",
            "feature_keys": [
                "admin:system:user-group:delete",
                "admin:system:user-group:delete-selected"
            ],
            "resource_key": "admin:system:user-group"
        }
    ]
}$json$::JSONB),
    ('admin:system:role', '4DNKLVRA', 'admin:read:system:role', $json${
    "bindings": [
        {
            "operation": "read",
            "feature_keys": [
                "admin:system:role:query",
                "admin:system:role:reset-query",
                "admin:system:role:refresh",
                "admin:system:role:view-detail"
            ],
            "resource_key": "admin:system:role"
        }
    ]
}$json$::JSONB),
    ('admin:system:role', 'GKJKHW7K', 'admin:create:system:role', $json${
    "bindings": [
        {
            "operation": "create",
            "feature_keys": [
                "admin:system:role:create"
            ],
            "resource_key": "admin:system:role"
        }
    ]
}$json$::JSONB),
    ('admin:system:role', 'FNAFGK5H', 'admin:update:system:role', $json${
    "bindings": [
        {
            "operation": "update",
            "feature_keys": [
                "admin:system:role:edit"
            ],
            "resource_key": "admin:system:role"
        }
    ]
}$json$::JSONB),
    ('admin:system:role', '5T55EQ78', 'admin:delete:system:role', $json${
    "bindings": [
        {
            "operation": "delete",
            "feature_keys": [
                "admin:system:role:delete",
                "admin:system:role:delete-selected"
            ],
            "resource_key": "admin:system:role"
        }
    ]
}$json$::JSONB),
    ('admin:system:action', '9EEJ8DST', 'admin:read:system:action', $json${
    "bindings": [
        {
            "operation": "read",
            "feature_keys": [
                "admin:system:action:query",
                "admin:system:action:reset-query",
                "admin:system:action:refresh",
                "admin:system:action:view-detail"
            ],
            "resource_key": "admin:system:action"
        }
    ]
}$json$::JSONB),
    ('admin:system:action', 'H4FXR6JH', 'admin:create:system:action', $json${
    "bindings": [
        {
            "operation": "create",
            "feature_keys": [
                "admin:system:action:create",
                "admin:system:action:create-group"
            ],
            "resource_key": "admin:system:action"
        }
    ]
}$json$::JSONB),
    ('admin:system:action', 'KLCM56X2', 'admin:update:system:action', $json${
    "bindings": [
        {
            "operation": "update",
            "feature_keys": [
                "admin:system:action:edit",
                "admin:system:action:reorder-groups",
                "admin:system:action:edit-group"
            ],
            "resource_key": "admin:system:action"
        }
    ]
}$json$::JSONB),
    ('admin:system:action', 'XSHDGMWH', 'admin:delete:system:action', $json${
    "bindings": [
        {
            "operation": "delete",
            "feature_keys": [
                "admin:system:action:delete",
                "admin:system:action:delete-selected",
                "admin:system:action:delete-group"
            ],
            "resource_key": "admin:system:action"
        }
    ]
}$json$::JSONB),
    ('admin:system:dictionary', 'JQE6LP8J', 'admin:read:system:dictionary', $json${
    "bindings": [
        {
            "operation": "read",
            "feature_keys": [
                "admin:system:dictionary:query",
                "admin:system:dictionary:reset-query",
                "admin:system:dictionary:refresh",
                "admin:system:dictionary:view-detail"
            ],
            "resource_key": "admin:system:dictionary"
        }
    ]
}$json$::JSONB),
    ('admin:system:dictionary', '26GMN39S', 'admin:create:system:dictionary', $json${
    "bindings": [
        {
            "operation": "create",
            "feature_keys": [
                "admin:system:dictionary:create"
            ],
            "resource_key": "admin:system:dictionary"
        }
    ]
}$json$::JSONB),
    ('admin:system:dictionary', 'QQSBAXV2', 'admin:update:system:dictionary', $json${
    "bindings": [
        {
            "operation": "update",
            "feature_keys": [
                "admin:system:dictionary:edit"
            ],
            "resource_key": "admin:system:dictionary"
        }
    ]
}$json$::JSONB),
    ('admin:system:dictionary', 'NHD8DG4H', 'admin:delete:system:dictionary', $json${
    "bindings": [
        {
            "operation": "delete",
            "feature_keys": [
                "admin:system:dictionary:delete",
                "admin:system:dictionary:delete-selected"
            ],
            "resource_key": "admin:system:dictionary"
        }
    ]
}$json$::JSONB),
    ('admin:system:msg', 'BBN739YH', 'admin:read:system:msg', $json${
    "bindings": [
        {
            "operation": "read",
            "feature_keys": [
                "admin:system:msg:query",
                "admin:system:msg:reset-query",
                "admin:system:msg:refresh",
                "admin:system:msg:view-detail"
            ],
            "resource_key": "admin:system:msg"
        }
    ]
}$json$::JSONB),
    ('admin:system:msg', '7FMYFTXL', 'admin:create:system:msg', $json${
    "bindings": [
        {
            "operation": "create",
            "feature_keys": [
                "admin:system:msg:send"
            ],
            "resource_key": "admin:system:msg"
        }
    ]
}$json$::JSONB),
    ('admin:system:msg', '9AS6RB32', 'admin:delete:system:msg', $json${
    "bindings": [
        {
            "operation": "delete",
            "feature_keys": [
                "admin:system:msg:delete",
                "admin:system:msg:delete-selected"
            ],
            "resource_key": "admin:system:msg"
        }
    ]
}$json$::JSONB),
    ('admin:audit:login', '7YDNCLSX', 'admin:read:audit:login', $json${
    "bindings": [
        {
            "operation": "read",
            "feature_keys": [
                "admin:audit:login:query",
                "admin:audit:login:reset-query",
                "admin:audit:login:refresh",
                "admin:audit:login:view-detail",
                "admin:audit:login:export-report"
            ],
            "resource_key": "admin:audit:login"
        }
    ]
}$json$::JSONB),
    ('admin:audit:operation', 'JJRFELGH', 'admin:read:audit:operation', $json${
    "bindings": [
        {
            "operation": "read",
            "feature_keys": [
                "admin:audit:operation:query",
                "admin:audit:operation:reset-query",
                "admin:audit:operation:refresh",
                "admin:audit:operation:view-detail",
                "admin:audit:operation:export-report"
            ],
            "resource_key": "admin:audit:operation"
        }
    ]
}$json$::JSONB),
    ('admin:dashboard:workspace', 'PTX6JQCH', 'admin:read:dashboard:workspace', $json${
    "bindings": [
        {
            "operation": "read",
            "feature_keys": [],
            "resource_key": "admin:dashboard:workspace"
        }
    ]
}$json$::JSONB),
    ('admin:system:high-risk', 'D8WAP65F', 'admin:grant:system:permission-admin', $json${
    "bindings": [
        {
            "operation": "read",
            "feature_keys": [
                "admin:system:role:query",
                "admin:system:role:reset-query",
                "admin:system:role:refresh",
                "admin:system:role:view-detail"
            ],
            "resource_key": "admin:system:role"
        },
        {
            "operation": "create",
            "feature_keys": [
                "admin:system:role:create"
            ],
            "resource_key": "admin:system:role"
        },
        {
            "operation": "update",
            "feature_keys": [
                "admin:system:role:edit"
            ],
            "resource_key": "admin:system:role"
        },
        {
            "operation": "delete",
            "feature_keys": [
                "admin:system:role:delete",
                "admin:system:role:delete-selected"
            ],
            "resource_key": "admin:system:role"
        },
        {
            "operation": "read",
            "feature_keys": [
                "admin:system:action:query",
                "admin:system:action:reset-query",
                "admin:system:action:refresh",
                "admin:system:action:view-detail"
            ],
            "resource_key": "admin:system:action"
        },
        {
            "operation": "create",
            "feature_keys": [
                "admin:system:action:create",
                "admin:system:action:create-group"
            ],
            "resource_key": "admin:system:action"
        },
        {
            "operation": "update",
            "feature_keys": [
                "admin:system:action:edit",
                "admin:system:action:edit-group",
                "admin:system:action:reorder-groups"
            ],
            "resource_key": "admin:system:action"
        },
        {
            "operation": "delete",
            "feature_keys": [
                "admin:system:action:delete",
                "admin:system:action:delete-selected",
                "admin:system:action:delete-group"
            ],
            "resource_key": "admin:system:action"
        },
        {
            "operation": "read",
            "feature_keys": [
                "admin:system:user:query",
                "admin:system:user:reset-query",
                "admin:system:user:refresh",
                "admin:system:user:view-detail"
            ],
            "resource_key": "admin:system:user"
        },
        {
            "operation": "create",
            "feature_keys": [
                "admin:system:user:create"
            ],
            "resource_key": "admin:system:user"
        },
        {
            "operation": "update",
            "feature_keys": [
                "admin:system:user:edit",
                "admin:system:user:approve",
                "admin:system:user:lock",
                "admin:system:user:unlock",
                "admin:system:user:reset-totp",
                "admin:system:user:reset-password"
            ],
            "resource_key": "admin:system:user"
        },
        {
            "operation": "delete",
            "feature_keys": [
                "admin:system:user:delete",
                "admin:system:user:delete-selected"
            ],
            "resource_key": "admin:system:user"
        },
        {
            "operation": "read",
            "feature_keys": [
                "admin:system:user-group:query",
                "admin:system:user-group:reset-query",
                "admin:system:user-group:refresh",
                "admin:system:user-group:view-detail",
                "admin:system:user-group:view-members"
            ],
            "resource_key": "admin:system:user-group"
        },
        {
            "operation": "create",
            "feature_keys": [
                "admin:system:user-group:create"
            ],
            "resource_key": "admin:system:user-group"
        },
        {
            "operation": "update",
            "feature_keys": [
                "admin:system:user-group:edit",
                "admin:system:user-group:add-members",
                "admin:system:user-group:remove-members"
            ],
            "resource_key": "admin:system:user-group"
        },
        {
            "operation": "delete",
            "feature_keys": [
                "admin:system:user-group:delete",
                "admin:system:user-group:delete-selected"
            ],
            "resource_key": "admin:system:user-group"
        }
    ]
}$json$::JSONB),
    ('admin:system:developer', '79RSGJ9H', 'admin:update:system:developer', $json${
    "bindings": [
        {
            "operation": "read",
            "feature_keys": [
                "admin:system:role:query",
                "admin:system:role:reset-query",
                "admin:system:role:refresh",
                "admin:system:role:view-detail"
            ],
            "resource_key": "admin:system:role"
        },
        {
            "operation": "create",
            "feature_keys": [
                "admin:system:role:create"
            ],
            "resource_key": "admin:system:role"
        },
        {
            "operation": "update",
            "feature_keys": [
                "admin:system:role:edit"
            ],
            "resource_key": "admin:system:role"
        },
        {
            "operation": "delete",
            "feature_keys": [
                "admin:system:role:delete",
                "admin:system:role:delete-selected"
            ],
            "resource_key": "admin:system:role"
        },
        {
            "operation": "read",
            "feature_keys": [
                "admin:system:action:query",
                "admin:system:action:reset-query",
                "admin:system:action:refresh",
                "admin:system:action:view-detail"
            ],
            "resource_key": "admin:system:action"
        },
        {
            "operation": "create",
            "feature_keys": [
                "admin:system:action:create",
                "admin:system:action:create-group"
            ],
            "resource_key": "admin:system:action"
        },
        {
            "operation": "update",
            "feature_keys": [
                "admin:system:action:edit",
                "admin:system:action:edit-group",
                "admin:system:action:reorder-groups"
            ],
            "resource_key": "admin:system:action"
        },
        {
            "operation": "delete",
            "feature_keys": [
                "admin:system:action:delete",
                "admin:system:action:delete-selected",
                "admin:system:action:delete-group"
            ],
            "resource_key": "admin:system:action"
        },
        {
            "operation": "read",
            "feature_keys": [
                "admin:system:user:query",
                "admin:system:user:reset-query",
                "admin:system:user:refresh",
                "admin:system:user:view-detail"
            ],
            "resource_key": "admin:system:user"
        },
        {
            "operation": "create",
            "feature_keys": [
                "admin:system:user:create"
            ],
            "resource_key": "admin:system:user"
        },
        {
            "operation": "update",
            "feature_keys": [
                "admin:system:user:edit",
                "admin:system:user:approve",
                "admin:system:user:lock",
                "admin:system:user:unlock",
                "admin:system:user:reset-totp",
                "admin:system:user:reset-password"
            ],
            "resource_key": "admin:system:user"
        },
        {
            "operation": "delete",
            "feature_keys": [
                "admin:system:user:delete",
                "admin:system:user:delete-selected"
            ],
            "resource_key": "admin:system:user"
        },
        {
            "operation": "read",
            "feature_keys": [
                "admin:system:user-group:query",
                "admin:system:user-group:reset-query",
                "admin:system:user-group:refresh",
                "admin:system:user-group:view-detail",
                "admin:system:user-group:view-members"
            ],
            "resource_key": "admin:system:user-group"
        },
        {
            "operation": "create",
            "feature_keys": [
                "admin:system:user-group:create"
            ],
            "resource_key": "admin:system:user-group"
        },
        {
            "operation": "update",
            "feature_keys": [
                "admin:system:user-group:edit",
                "admin:system:user-group:add-members",
                "admin:system:user-group:remove-members"
            ],
            "resource_key": "admin:system:user-group"
        },
        {
            "operation": "delete",
            "feature_keys": [
                "admin:system:user-group:delete",
                "admin:system:user-group:delete-selected"
            ],
            "resource_key": "admin:system:user-group"
        },
        {
            "operation": "read",
            "feature_keys": [
                "admin:system:developer:compare-online",
                "admin:system:developer:refresh"
            ],
            "resource_key": "admin:system:developer"
        },
        {
            "operation": "update",
            "feature_keys": [
                "admin:system:developer:publish"
            ],
            "resource_key": "admin:system:developer"
        }
    ]
}$json$::JSONB),
    ('admin:system:mail-template', '8DJ6RDCG', 'admin:read:system:mail-template', $json${
    "bindings": [
        {
            "operation": "read",
            "feature_keys": [
                "admin:system:mail-template:query",
                "admin:system:mail-template:reset-query",
                "admin:system:mail-template:refresh",
                "admin:system:mail-template:view-detail"
            ],
            "resource_key": "admin:system:mail-template"
        }
    ]
}$json$::JSONB),
    ('admin:system:mail-template', 'XMKNQYYK', 'admin:create:system:mail-template', $json${
    "bindings": [
        {
            "operation": "create",
            "feature_keys": [
                "admin:system:mail-template:create"
            ],
            "resource_key": "admin:system:mail-template"
        }
    ]
}$json$::JSONB),
    ('admin:system:mail-template', '8HNBFESY', 'admin:update:system:mail-template', $json${
    "bindings": [
        {
            "operation": "update",
            "feature_keys": [
                "admin:system:mail-template:edit",
                "admin:system:mail-template:publish"
            ],
            "resource_key": "admin:system:mail-template"
        }
    ]
}$json$::JSONB),
    ('admin:system:mail-template', 'LJTMGVKH', 'admin:delete:system:mail-template', $json${
    "bindings": [
        {
            "operation": "delete",
            "feature_keys": [
                "admin:system:mail-template:delete"
            ],
            "resource_key": "admin:system:mail-template"
        }
    ]
}$json$::JSONB),
    ('h5:system:high-risk', '6LJM7Y9H', 'h5:all:system:all', $json${
    "bindings": [
        {
            "operation": "*",
            "feature_keys": [],
            "resource_key": "h5:high-risk:all"
        }
    ],
    "permission_scope": "*"
}$json$::JSONB),
    ('h5:system:default', 'NBHQ7BK4', 'h5:default:system:default', $json${
    "builtin": "default",
    "feature_keys": [
        "h5:account:profile:default-access",
        "h5:msg:inbox:default-access",
        "h5:default:session:access"
    ],
    "resource_keys": [
        "h5:account:profile",
        "h5:msg:inbox",
        "h5:default:session",
        "h5:dashboard:overview"
    ]
}$json$::JSONB),
    ('h5:dashboard:overview', 'RCPT78YD', 'h5:read:dashboard:overview', $json${
    "bindings": [
        {
            "operation": "read",
            "feature_keys": [],
            "resource_key": "h5:dashboard:overview"
        }
    ]
}$json$::JSONB),
    ('h5:system:user', 'VACWQL52', 'h5:read:system:user', $json${
    "bindings": [
        {
            "operation": "read",
            "feature_keys": [
                "h5:system:user:query",
                "h5:system:user:reset-query",
                "h5:system:user:refresh",
                "h5:system:user:view-detail"
            ],
            "resource_key": "h5:system:user"
        }
    ]
}$json$::JSONB),
    ('h5:system:user', '4QLX54YB', 'h5:create:system:user', $json${
    "bindings": [
        {
            "operation": "create",
            "feature_keys": [
                "h5:system:user:create"
            ],
            "resource_key": "h5:system:user"
        }
    ]
}$json$::JSONB),
    ('h5:system:user', 'KMQW82RG', 'h5:update:system:user', $json${
    "bindings": [
        {
            "operation": "update",
            "feature_keys": [
                "h5:system:user:edit",
                "h5:system:user:approve",
                "h5:system:user:lock",
                "h5:system:user:unlock",
                "h5:system:user:reset-totp",
                "h5:system:user:reset-password"
            ],
            "resource_key": "h5:system:user"
        }
    ]
}$json$::JSONB),
    ('h5:system:user', 'XKK3MJ27', 'h5:delete:system:user', $json${
    "bindings": [
        {
            "operation": "delete",
            "feature_keys": [
                "h5:system:user:delete",
                "h5:system:user:delete-selected"
            ],
            "resource_key": "h5:system:user"
        }
    ]
}$json$::JSONB),
    ('h5:system:user-group', '7X7MAVYT', 'h5:read:system:user-group', $json${
    "bindings": [
        {
            "operation": "read",
            "feature_keys": [
                "h5:system:user-group:query",
                "h5:system:user-group:reset-query",
                "h5:system:user-group:refresh",
                "h5:system:user-group:view-detail",
                "h5:system:user-group:view-members"
            ],
            "resource_key": "h5:system:user-group"
        }
    ]
}$json$::JSONB),
    ('h5:system:user-group', 'CRN5QY8A', 'h5:create:system:user-group', $json${
    "bindings": [
        {
            "operation": "create",
            "feature_keys": [
                "h5:system:user-group:create"
            ],
            "resource_key": "h5:system:user-group"
        }
    ]
}$json$::JSONB),
    ('h5:system:user-group', '8D2CBJJ7', 'h5:update:system:user-group', $json${
    "bindings": [
        {
            "operation": "update",
            "feature_keys": [
                "h5:system:user-group:edit",
                "h5:system:user-group:add-members",
                "h5:system:user-group:remove-members"
            ],
            "resource_key": "h5:system:user-group"
        }
    ]
}$json$::JSONB),
    ('h5:system:user-group', 'NDQB6VJH', 'h5:delete:system:user-group', $json${
    "bindings": [
        {
            "operation": "delete",
            "feature_keys": [
                "h5:system:user-group:delete",
                "h5:system:user-group:delete-selected"
            ],
            "resource_key": "h5:system:user-group"
        }
    ]
}$json$::JSONB),
    ('h5:system:role', 'YRG66SDH', 'h5:read:system:role', $json${
    "bindings": [
        {
            "operation": "read",
            "feature_keys": [
                "h5:system:role:query",
                "h5:system:role:reset-query",
                "h5:system:role:refresh",
                "h5:system:role:view-detail"
            ],
            "resource_key": "h5:system:role"
        }
    ]
}$json$::JSONB),
    ('h5:system:role', 'XATJTLNT', 'h5:create:system:role', $json${
    "bindings": [
        {
            "operation": "create",
            "feature_keys": [
                "h5:system:role:create"
            ],
            "resource_key": "h5:system:role"
        }
    ]
}$json$::JSONB),
    ('h5:system:role', 'S87NGCJG', 'h5:update:system:role', $json${
    "bindings": [
        {
            "operation": "update",
            "feature_keys": [
                "h5:system:role:edit"
            ],
            "resource_key": "h5:system:role"
        }
    ]
}$json$::JSONB),
    ('h5:system:role', 'RWGGRYBF', 'h5:delete:system:role', $json${
    "bindings": [
        {
            "operation": "delete",
            "feature_keys": [
                "h5:system:role:delete",
                "h5:system:role:delete-selected"
            ],
            "resource_key": "h5:system:role"
        }
    ]
}$json$::JSONB),
    ('h5:system:action', 'NC26Y9DX', 'h5:read:system:action', $json${
    "bindings": [
        {
            "operation": "read",
            "feature_keys": [
                "h5:system:action:query",
                "h5:system:action:reset-query",
                "h5:system:action:refresh",
                "h5:system:action:view-detail"
            ],
            "resource_key": "h5:system:action"
        }
    ]
}$json$::JSONB),
    ('h5:system:action', 'BVAKV82X', 'h5:create:system:action', $json${
    "bindings": [
        {
            "operation": "create",
            "feature_keys": [
                "h5:system:action:create",
                "h5:system:action:create-group"
            ],
            "resource_key": "h5:system:action"
        }
    ]
}$json$::JSONB),
    ('h5:system:action', 'CDQWYC6P', 'h5:update:system:action', $json${
    "bindings": [
        {
            "operation": "update",
            "feature_keys": [
                "h5:system:action:edit",
                "h5:system:action:reorder-groups",
                "h5:system:action:edit-group"
            ],
            "resource_key": "h5:system:action"
        }
    ]
}$json$::JSONB),
    ('h5:system:action', '8666HVQL', 'h5:delete:system:action', $json${
    "bindings": [
        {
            "operation": "delete",
            "feature_keys": [
                "h5:system:action:delete",
                "h5:system:action:delete-selected",
                "h5:system:action:delete-group"
            ],
            "resource_key": "h5:system:action"
        }
    ]
}$json$::JSONB),
    ('h5:system:dictionary', '9CK8AJRP', 'h5:read:system:dictionary', $json${
    "bindings": [
        {
            "operation": "read",
            "feature_keys": [
                "h5:system:dictionary:query",
                "h5:system:dictionary:reset-query",
                "h5:system:dictionary:refresh",
                "h5:system:dictionary:view-detail"
            ],
            "resource_key": "h5:system:dictionary"
        }
    ]
}$json$::JSONB),
    ('h5:system:dictionary', 'F4VME5B3', 'h5:create:system:dictionary', $json${
    "bindings": [
        {
            "operation": "create",
            "feature_keys": [
                "h5:system:dictionary:create"
            ],
            "resource_key": "h5:system:dictionary"
        }
    ]
}$json$::JSONB),
    ('h5:system:dictionary', 'PR8L5KBV', 'h5:update:system:dictionary', $json${
    "bindings": [
        {
            "operation": "update",
            "feature_keys": [
                "h5:system:dictionary:edit"
            ],
            "resource_key": "h5:system:dictionary"
        }
    ]
}$json$::JSONB),
    ('h5:system:dictionary', 'N2RCB8HF', 'h5:delete:system:dictionary', $json${
    "bindings": [
        {
            "operation": "delete",
            "feature_keys": [
                "h5:system:dictionary:delete",
                "h5:system:dictionary:delete-selected"
            ],
            "resource_key": "h5:system:dictionary"
        }
    ]
}$json$::JSONB),
    ('h5:system:msg', 'QQVYPX62', 'h5:read:system:msg', $json${
    "bindings": [
        {
            "operation": "read",
            "feature_keys": [
                "h5:system:msg:query",
                "h5:system:msg:reset-query",
                "h5:system:msg:refresh",
                "h5:system:msg:view-detail"
            ],
            "resource_key": "h5:system:msg"
        }
    ]
}$json$::JSONB),
    ('h5:system:msg', 'SXERA4EK', 'h5:create:system:msg', $json${
    "bindings": [
        {
            "operation": "create",
            "feature_keys": [
                "h5:system:msg:send"
            ],
            "resource_key": "h5:system:msg"
        }
    ]
}$json$::JSONB),
    ('h5:system:msg', 'G75HQAXX', 'h5:delete:system:msg', $json${
    "bindings": [
        {
            "operation": "delete",
            "feature_keys": [
                "h5:system:msg:delete",
                "h5:system:msg:delete-selected"
            ],
            "resource_key": "h5:system:msg"
        }
    ]
}$json$::JSONB),
    ('h5:audit:login', 'G2552X69', 'h5:read:audit:login', $json${
    "bindings": [
        {
            "operation": "read",
            "feature_keys": [
                "h5:audit:login:query",
                "h5:audit:login:reset-query",
                "h5:audit:login:refresh",
                "h5:audit:login:view-detail",
                "h5:audit:login:export-report"
            ],
            "resource_key": "h5:audit:login"
        }
    ]
}$json$::JSONB),
    ('h5:audit:operation', '78VJC2DN', 'h5:read:audit:operation', $json${
    "bindings": [
        {
            "operation": "read",
            "feature_keys": [
                "h5:audit:operation:query",
                "h5:audit:operation:reset-query",
                "h5:audit:operation:refresh",
                "h5:audit:operation:view-detail",
                "h5:audit:operation:export-report"
            ],
            "resource_key": "h5:audit:operation"
        }
    ]
}$json$::JSONB),
    ('h5:dashboard:workspace', '9XATF5B7', 'h5:read:dashboard:workspace', $json${
    "bindings": [
        {
            "operation": "read",
            "feature_keys": [],
            "resource_key": "h5:dashboard:workspace"
        }
    ]
}$json$::JSONB),
    ('h5:system:high-risk', 'FSADWVTY', 'h5:grant:system:permission-admin', $json${
    "bindings": [
        {
            "operation": "read",
            "feature_keys": [
                "h5:system:role:query",
                "h5:system:role:reset-query",
                "h5:system:role:refresh",
                "h5:system:role:view-detail"
            ],
            "resource_key": "h5:system:role"
        },
        {
            "operation": "create",
            "feature_keys": [
                "h5:system:role:create"
            ],
            "resource_key": "h5:system:role"
        },
        {
            "operation": "update",
            "feature_keys": [
                "h5:system:role:edit"
            ],
            "resource_key": "h5:system:role"
        },
        {
            "operation": "delete",
            "feature_keys": [
                "h5:system:role:delete",
                "h5:system:role:delete-selected"
            ],
            "resource_key": "h5:system:role"
        },
        {
            "operation": "read",
            "feature_keys": [
                "h5:system:action:query",
                "h5:system:action:reset-query",
                "h5:system:action:refresh",
                "h5:system:action:view-detail"
            ],
            "resource_key": "h5:system:action"
        },
        {
            "operation": "create",
            "feature_keys": [
                "h5:system:action:create",
                "h5:system:action:create-group"
            ],
            "resource_key": "h5:system:action"
        },
        {
            "operation": "update",
            "feature_keys": [
                "h5:system:action:edit",
                "h5:system:action:edit-group",
                "h5:system:action:reorder-groups"
            ],
            "resource_key": "h5:system:action"
        },
        {
            "operation": "delete",
            "feature_keys": [
                "h5:system:action:delete",
                "h5:system:action:delete-selected",
                "h5:system:action:delete-group"
            ],
            "resource_key": "h5:system:action"
        },
        {
            "operation": "read",
            "feature_keys": [
                "h5:system:user:query",
                "h5:system:user:reset-query",
                "h5:system:user:refresh",
                "h5:system:user:view-detail"
            ],
            "resource_key": "h5:system:user"
        },
        {
            "operation": "create",
            "feature_keys": [
                "h5:system:user:create"
            ],
            "resource_key": "h5:system:user"
        },
        {
            "operation": "update",
            "feature_keys": [
                "h5:system:user:edit",
                "h5:system:user:approve",
                "h5:system:user:lock",
                "h5:system:user:unlock",
                "h5:system:user:reset-totp",
                "h5:system:user:reset-password"
            ],
            "resource_key": "h5:system:user"
        },
        {
            "operation": "delete",
            "feature_keys": [
                "h5:system:user:delete",
                "h5:system:user:delete-selected"
            ],
            "resource_key": "h5:system:user"
        },
        {
            "operation": "read",
            "feature_keys": [
                "h5:system:user-group:query",
                "h5:system:user-group:reset-query",
                "h5:system:user-group:refresh",
                "h5:system:user-group:view-detail",
                "h5:system:user-group:view-members"
            ],
            "resource_key": "h5:system:user-group"
        },
        {
            "operation": "create",
            "feature_keys": [
                "h5:system:user-group:create"
            ],
            "resource_key": "h5:system:user-group"
        },
        {
            "operation": "update",
            "feature_keys": [
                "h5:system:user-group:edit",
                "h5:system:user-group:add-members",
                "h5:system:user-group:remove-members"
            ],
            "resource_key": "h5:system:user-group"
        },
        {
            "operation": "delete",
            "feature_keys": [
                "h5:system:user-group:delete",
                "h5:system:user-group:delete-selected"
            ],
            "resource_key": "h5:system:user-group"
        }
    ]
}$json$::JSONB),
    ('h5:system:developer', 'X8M3T8RP', 'h5:update:system:developer', $json${
    "bindings": [
        {
            "operation": "read",
            "feature_keys": [
                "h5:system:role:query",
                "h5:system:role:reset-query",
                "h5:system:role:refresh",
                "h5:system:role:view-detail"
            ],
            "resource_key": "h5:system:role"
        },
        {
            "operation": "create",
            "feature_keys": [
                "h5:system:role:create"
            ],
            "resource_key": "h5:system:role"
        },
        {
            "operation": "update",
            "feature_keys": [
                "h5:system:role:edit"
            ],
            "resource_key": "h5:system:role"
        },
        {
            "operation": "delete",
            "feature_keys": [
                "h5:system:role:delete",
                "h5:system:role:delete-selected"
            ],
            "resource_key": "h5:system:role"
        },
        {
            "operation": "read",
            "feature_keys": [
                "h5:system:action:query",
                "h5:system:action:reset-query",
                "h5:system:action:refresh",
                "h5:system:action:view-detail"
            ],
            "resource_key": "h5:system:action"
        },
        {
            "operation": "create",
            "feature_keys": [
                "h5:system:action:create",
                "h5:system:action:create-group"
            ],
            "resource_key": "h5:system:action"
        },
        {
            "operation": "update",
            "feature_keys": [
                "h5:system:action:edit",
                "h5:system:action:edit-group",
                "h5:system:action:reorder-groups"
            ],
            "resource_key": "h5:system:action"
        },
        {
            "operation": "delete",
            "feature_keys": [
                "h5:system:action:delete",
                "h5:system:action:delete-selected",
                "h5:system:action:delete-group"
            ],
            "resource_key": "h5:system:action"
        },
        {
            "operation": "read",
            "feature_keys": [
                "h5:system:user:query",
                "h5:system:user:reset-query",
                "h5:system:user:refresh",
                "h5:system:user:view-detail"
            ],
            "resource_key": "h5:system:user"
        },
        {
            "operation": "create",
            "feature_keys": [
                "h5:system:user:create"
            ],
            "resource_key": "h5:system:user"
        },
        {
            "operation": "update",
            "feature_keys": [
                "h5:system:user:edit",
                "h5:system:user:approve",
                "h5:system:user:lock",
                "h5:system:user:unlock",
                "h5:system:user:reset-totp",
                "h5:system:user:reset-password"
            ],
            "resource_key": "h5:system:user"
        },
        {
            "operation": "delete",
            "feature_keys": [
                "h5:system:user:delete",
                "h5:system:user:delete-selected"
            ],
            "resource_key": "h5:system:user"
        },
        {
            "operation": "read",
            "feature_keys": [
                "h5:system:user-group:query",
                "h5:system:user-group:reset-query",
                "h5:system:user-group:refresh",
                "h5:system:user-group:view-detail",
                "h5:system:user-group:view-members"
            ],
            "resource_key": "h5:system:user-group"
        },
        {
            "operation": "create",
            "feature_keys": [
                "h5:system:user-group:create"
            ],
            "resource_key": "h5:system:user-group"
        },
        {
            "operation": "update",
            "feature_keys": [
                "h5:system:user-group:edit",
                "h5:system:user-group:add-members",
                "h5:system:user-group:remove-members"
            ],
            "resource_key": "h5:system:user-group"
        },
        {
            "operation": "delete",
            "feature_keys": [
                "h5:system:user-group:delete",
                "h5:system:user-group:delete-selected"
            ],
            "resource_key": "h5:system:user-group"
        },
        {
            "operation": "read",
            "feature_keys": [
                "h5:system:developer:compare-online",
                "h5:system:developer:refresh"
            ],
            "resource_key": "h5:system:developer"
        },
        {
            "operation": "update",
            "feature_keys": [
                "h5:system:developer:publish"
            ],
            "resource_key": "h5:system:developer"
        }
    ]
}$json$::JSONB),
    ('h5:system:mail-template', 'LQJM57QW', 'h5:read:system:mail-template', $json${
    "bindings": [
        {
            "operation": "read",
            "feature_keys": [
                "h5:system:mail-template:query",
                "h5:system:mail-template:reset-query",
                "h5:system:mail-template:refresh",
                "h5:system:mail-template:view-detail"
            ],
            "resource_key": "h5:system:mail-template"
        }
    ]
}$json$::JSONB),
    ('h5:system:mail-template', 'X4YH2JQ7', 'h5:create:system:mail-template', $json${
    "bindings": [
        {
            "operation": "create",
            "feature_keys": [
                "h5:system:mail-template:create"
            ],
            "resource_key": "h5:system:mail-template"
        }
    ]
}$json$::JSONB),
    ('h5:system:mail-template', 'QNE35QRB', 'h5:update:system:mail-template', $json${
    "bindings": [
        {
            "operation": "update",
            "feature_keys": [
                "h5:system:mail-template:edit",
                "h5:system:mail-template:publish"
            ],
            "resource_key": "h5:system:mail-template"
        }
    ]
}$json$::JSONB),
    ('h5:system:mail-template', 'TRDS8HQG', 'h5:delete:system:mail-template', $json${
    "bindings": [
        {
            "operation": "delete",
            "feature_keys": [
                "h5:system:mail-template:delete"
            ],
            "resource_key": "h5:system:mail-template"
        }
    ]
}$json$::JSONB),
    ('mini:system:high-risk', 'GG73WRM5', 'mini:all:system:all', $json${
    "bindings": [
        {
            "operation": "*",
            "feature_keys": [],
            "resource_key": "mini:high-risk:all"
        }
    ],
    "permission_scope": "*"
}$json$::JSONB),
    ('app:system:high-risk', 'PQ3DCJTR', 'app:all:system:all', $json${
    "bindings": [
        {
            "operation": "*",
            "feature_keys": [],
            "resource_key": "app:high-risk:all"
        }
    ],
    "permission_scope": "*"
}$json$::JSONB);

-- +migrate Down
-- Undo only the table seeded above. DELETE avoids requiring action relation tables
-- (which reference t_action) to participate in a TRUNCATE.
DELETE FROM t_action;

SELECT setval(pg_get_serial_sequence('t_action', 'id'), 1, FALSE);
