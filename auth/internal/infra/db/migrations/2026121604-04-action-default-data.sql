-- +migrate Up
-- Final action definitions. Codes remain stable assignment identities; words and
-- multilingual action keys identify each scope:operation:module:resource.
-- Binding-backed actions resolve their UI and endpoints from the current resource catalog on read.
INSERT INTO t_action (action_group, code, word, config) VALUES
    ('admin:system:high-risk', 'HWGY75KR', 'admin:all:system:all', $json${
    "bindings": [
        {
            "operation": "*",
            "feature_keys": [],
            "resource_key": "admin:high-risk:all"
        }
    ],
    "permission_scope": "*"
}$json$::JSONB),
    ('admin:system:default', '5JWAEXSW', 'admin:default:system:default', $json${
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
    ('admin:dashboard:overview', 'MSLJCEY5', 'admin:read:dashboard:overview', $json${
    "bindings": [
        {
            "operation": "read",
            "feature_keys": [],
            "resource_key": "admin:dashboard:overview"
        }
    ]
}$json$::JSONB),
    ('admin:system:user', '7BYPPLLB', 'admin:read:system:user', $json${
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
    ('admin:system:user', 'L4EXJA2J', 'admin:create:system:user', $json${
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
    ('admin:system:user', 'QFPCVJA2', 'admin:update:system:user', $json${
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
    ('admin:system:user', 'CNVJHXLR', 'admin:delete:system:user', $json${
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
    ('admin:system:user-group', 'XSE4954A', 'admin:read:system:user-group', $json${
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
    ('admin:system:user-group', 'E599ASRP', 'admin:create:system:user-group', $json${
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
    ('admin:system:user-group', 'LYDK84P4', 'admin:update:system:user-group', $json${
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
    ('admin:system:user-group', '55CJHF4C', 'admin:delete:system:user-group', $json${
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
    ('admin:system:role', '6XDSH6V6', 'admin:read:system:role', $json${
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
    ('admin:system:role', 'D53N2SKL', 'admin:create:system:role', $json${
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
    ('admin:system:role', 'CE7769X4', 'admin:update:system:role', $json${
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
    ('admin:system:role', 'YEDCR2MS', 'admin:delete:system:role', $json${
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
    ('admin:system:action', 'Y6PW5GDA', 'admin:read:system:action', $json${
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
    ('admin:system:action', 'XLXJEQVV', 'admin:create:system:action', $json${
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
    ('admin:system:action', '3MWED4JQ', 'admin:update:system:action', $json${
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
    ('admin:system:action', 'HQKJGGA3', 'admin:delete:system:action', $json${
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
    ('admin:system:dictionary', 'J5LEF85M', 'admin:read:system:dictionary', $json${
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
    ('admin:system:dictionary', 'EJ26554P', 'admin:create:system:dictionary', $json${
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
    ('admin:system:dictionary', '3NN9TH2E', 'admin:update:system:dictionary', $json${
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
    ('admin:system:dictionary', 'TQ7N44TA', 'admin:delete:system:dictionary', $json${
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
    ('admin:system:msg', 'BAE4SYQ3', 'admin:read:system:msg', $json${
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
    ('admin:system:msg', '4T46DWNH', 'admin:create:system:msg', $json${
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
    ('admin:system:msg', 'BFL82LRT', 'admin:delete:system:msg', $json${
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
    ('admin:audit:login', 'HXKAQJ2A', 'admin:read:audit:login', $json${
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
    ('admin:audit:operation', 'R6EREERR', 'admin:read:audit:operation', $json${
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
    ('admin:dashboard:workspace', 'BCATD3RE', 'admin:read:dashboard:workspace', $json${
    "bindings": [
        {
            "operation": "read",
            "feature_keys": [],
            "resource_key": "admin:dashboard:workspace"
        }
    ]
}$json$::JSONB),
    ('admin:system:high-risk', 'EQLAPVRK', 'admin:grant:system:permission-admin', $json${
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
    ('admin:system:developer', '676WXB7Y', 'admin:update:system:developer', $json${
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
    ('admin:system:mail-template', 'GEPKG24G', 'admin:read:system:mail-template', $json${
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
    ('admin:system:mail-template', '8CFCRQB2', 'admin:create:system:mail-template', $json${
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
    ('admin:system:mail-template', 'BELKD75N', 'admin:update:system:mail-template', $json${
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
    ('admin:system:mail-template', 'WT6BWBC6', 'admin:delete:system:mail-template', $json${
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
    ('h5:system:high-risk', '9E3GL75V', 'h5:all:system:all', $json${
    "bindings": [
        {
            "operation": "*",
            "feature_keys": [],
            "resource_key": "h5:high-risk:all"
        }
    ],
    "permission_scope": "*"
}$json$::JSONB),
    ('h5:system:default', 'H59LLBJ5', 'h5:default:system:default', $json${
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
    ('h5:dashboard:overview', 'SPJFGMME', 'h5:read:dashboard:overview', $json${
    "bindings": [
        {
            "operation": "read",
            "feature_keys": [],
            "resource_key": "h5:dashboard:overview"
        }
    ]
}$json$::JSONB),
    ('h5:system:user', 'PE43YXLC', 'h5:read:system:user', $json${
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
    ('h5:system:user', '84298SWT', 'h5:create:system:user', $json${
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
    ('h5:system:user', 'TMX4TH75', 'h5:update:system:user', $json${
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
    ('h5:system:user', 'WQ4MY3F4', 'h5:delete:system:user', $json${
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
    ('h5:system:user-group', '7R686WHX', 'h5:read:system:user-group', $json${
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
    ('h5:system:user-group', '3QC63E9N', 'h5:create:system:user-group', $json${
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
    ('h5:system:user-group', 'GPF86YDN', 'h5:update:system:user-group', $json${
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
    ('h5:system:user-group', 'BCGBDNG2', 'h5:delete:system:user-group', $json${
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
    ('h5:system:role', 'HP45JGT4', 'h5:read:system:role', $json${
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
    ('h5:system:role', 'HHMTACEF', 'h5:create:system:role', $json${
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
    ('h5:system:role', 'BCFGQW44', 'h5:update:system:role', $json${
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
    ('h5:system:role', '36APHC95', 'h5:delete:system:role', $json${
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
    ('h5:system:action', 'L2HSCQKT', 'h5:read:system:action', $json${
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
    ('h5:system:action', 'JEJGCJKD', 'h5:create:system:action', $json${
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
    ('h5:system:action', 'RSLGYG3J', 'h5:update:system:action', $json${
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
    ('h5:system:action', 'FGHFCNLP', 'h5:delete:system:action', $json${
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
    ('h5:system:dictionary', 'R8KDQQB8', 'h5:read:system:dictionary', $json${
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
    ('h5:system:dictionary', 'DPPK7JBT', 'h5:create:system:dictionary', $json${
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
    ('h5:system:dictionary', '3NLCEMVG', 'h5:update:system:dictionary', $json${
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
    ('h5:system:dictionary', '5DG9YMFG', 'h5:delete:system:dictionary', $json${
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
    ('h5:system:msg', 'SN5DACFL', 'h5:read:system:msg', $json${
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
    ('h5:system:msg', '2EGJN25Q', 'h5:create:system:msg', $json${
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
    ('h5:system:msg', 'TES5Y8NF', 'h5:delete:system:msg', $json${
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
    ('h5:audit:login', 'PFSJN8JM', 'h5:read:audit:login', $json${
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
    ('h5:audit:operation', 'GBEHKRJ7', 'h5:read:audit:operation', $json${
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
    ('h5:dashboard:workspace', '5HVAQWAC', 'h5:read:dashboard:workspace', $json${
    "bindings": [
        {
            "operation": "read",
            "feature_keys": [],
            "resource_key": "h5:dashboard:workspace"
        }
    ]
}$json$::JSONB),
    ('h5:system:high-risk', 'JM599GAV', 'h5:grant:system:permission-admin', $json${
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
    ('h5:system:developer', '74D8SR33', 'h5:update:system:developer', $json${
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
    ('h5:system:mail-template', 'L7BPPSFD', 'h5:read:system:mail-template', $json${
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
    ('h5:system:mail-template', '2BBQEH6K', 'h5:create:system:mail-template', $json${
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
    ('h5:system:mail-template', 'L2SDM22A', 'h5:update:system:mail-template', $json${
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
    ('h5:system:mail-template', '9LD2WSBE', 'h5:delete:system:mail-template', $json${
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
    ('mini:system:high-risk', '24W8FF3F', 'mini:all:system:all', $json${
    "bindings": [
        {
            "operation": "*",
            "feature_keys": [],
            "resource_key": "mini:high-risk:all"
        }
    ],
    "permission_scope": "*"
}$json$::JSONB),
    ('app:system:high-risk', 'PB8Q6Y25', 'app:all:system:all', $json${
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
