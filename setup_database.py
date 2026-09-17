# === LICENSE HEADER START ===
# Copyright (c) 2025 Robert Brake
# This file is part of a proprietary software project.
# Unauthorized use, modification, or distribution is strictly prohibited.
# === LICENSE HEADER END ===

"""
setup_database.py
Creates minimal multi-tenant tables and applies small idempotent upgrades.
Called once per Gunicorn master (see app/app.py lock) and safe to re-run.
"""

import os
import logging
from datetime import datetime

from dotenv import load_dotenv

from database import execute_query

load_dotenv()
logger = logging.getLogger(__name__)


def _column_exists(table_name: str, column_name: str) -> bool:
    row = execute_query(
        """
        SELECT 1
        FROM information_schema.columns
        WHERE table_schema = 'public' AND table_name = %s AND column_name = %s
        LIMIT 1
        """,
        (table_name, column_name),
        fetch_one=True,
    )
    return row is not None


def _ensure_column(table_name: str, column_name: str, ddl: str) -> None:
    if not _column_exists(table_name, column_name):
        execute_query(ddl, fetch_all=False)
        logger.info("Applied schema change: %s.%s", table_name, column_name)


def init_db() -> None:
    """Create core tables and seed default tenant + admin user."""
    try:
        execute_query(
            """
            CREATE TABLE IF NOT EXISTS tenants (
                id SERIAL PRIMARY KEY,
                name TEXT NOT NULL DEFAULT 'Default',
                owner_user_id INTEGER,
                created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
                updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
            );
            """,
            fetch_all=False,
        )
        _ensure_column(
            "tenants",
            "owner_user_id",
            "ALTER TABLE tenants ADD COLUMN owner_user_id INTEGER;",
        )

        execute_query(
            """
            CREATE TABLE IF NOT EXISTS blocked_registration_prefixes (
                id SERIAL PRIMARY KEY,
                prefix TEXT NOT NULL UNIQUE,
                created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
            );
            """,
            fetch_all=False,
        )

        execute_query(
            """
            CREATE TABLE IF NOT EXISTS security_events (
                id SERIAL PRIMARY KEY,
                event_type TEXT NOT NULL,
                user_id INTEGER,
                ip_address TEXT,
                user_agent TEXT,
                details JSONB,
                created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
            );
            """,
            fetch_all=False,
        )

        execute_query(
            """
            CREATE TABLE IF NOT EXISTS users (
                id SERIAL PRIMARY KEY,
                tenant_id INTEGER NOT NULL REFERENCES tenants(id) ON DELETE CASCADE,
                username TEXT NOT NULL,
                email TEXT NOT NULL,
                password_hash TEXT NOT NULL,
                is_admin BOOLEAN DEFAULT FALSE,
                is_site_admin BOOLEAN DEFAULT FALSE,
                email_verified BOOLEAN DEFAULT FALSE,
                verification_token TEXT,
                personal_email TEXT,
                personal_email_verified BOOLEAN DEFAULT FALSE,
                personal_email_verification_token TEXT,
                password_reset_token TEXT,
                password_reset_expires TIMESTAMP,
                stripe_customer_id TEXT,
                last_login TIMESTAMP,
                created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
                updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
                UNIQUE (tenant_id, username),
                UNIQUE (tenant_id, email)
            );
            """,
            fetch_all=False,
        )

        # Idempotent column adds for existing DBs upgraded from older templates
        _ensure_column(
            "users",
            "tenant_id",
            "ALTER TABLE users ADD COLUMN tenant_id INTEGER REFERENCES tenants(id) ON DELETE CASCADE;",
        )
        _ensure_column(
            "users",
            "is_site_admin",
            "ALTER TABLE users ADD COLUMN is_site_admin BOOLEAN DEFAULT FALSE;",
        )

        row = execute_query("SELECT id FROM tenants ORDER BY id LIMIT 1", fetch_one=True)
        if not row:
            execute_query(
                "INSERT INTO tenants (name) VALUES ('Default')",
                fetch_all=False,
            )
            row = execute_query("SELECT id FROM tenants ORDER BY id LIMIT 1", fetch_one=True)
        default_tenant_id = row["id"] if row else 1

        # Backfill tenant_id for legacy rows (if any)
        execute_query(
            "UPDATE users SET tenant_id = %s WHERE tenant_id IS NULL",
            (default_tenant_id,),
            fetch_all=False,
        )

        admin_user = (os.environ.get("ADMIN_USERNAME_IN_DB") or "admin").strip()
        admin_email = (os.environ.get("ADMIN_EMAIL_IN_DB") or "").strip().lower()
        admin_password = os.environ.get("ADMIN_PASSWORD_IN_DB") or ""

        if admin_email and admin_password:
            from werkzeug.security import generate_password_hash

            exists = execute_query(
                """
                SELECT id FROM users
                WHERE tenant_id = %s AND (LOWER(email) = %s OR LOWER(username) = %s)
                LIMIT 1
                """,
                (default_tenant_id, admin_email, admin_user.lower()),
                fetch_one=True,
            )
            if not exists:
                ph = generate_password_hash(admin_password)
                execute_query(
                    """
                    INSERT INTO users (
                        tenant_id, username, email, password_hash, is_admin, is_site_admin,
                        email_verified, verification_token, created_at
                    ) VALUES (%s, %s, %s, %s, TRUE, TRUE, TRUE, NULL, %s)
                    """,
                    (
                        default_tenant_id,
                        admin_user,
                        admin_email,
                        ph,
                        datetime.utcnow(),
                    ),
                    fetch_all=False,
                )
                logger.info("Seeded admin user %s", admin_user)
        else:
            logger.warning(
                "ADMIN_EMAIL_IN_DB / ADMIN_PASSWORD_IN_DB not set; skipping admin seed"
            )

        # Site-wide admin flag (global /admin); tenant owners use is_admin only.
        admin_email_flag = (os.environ.get("ADMIN_EMAIL_IN_DB") or "").strip().lower()
        if admin_email_flag:
            execute_query(
                """
                UPDATE users SET is_site_admin = TRUE
                WHERE LOWER(TRIM(email)) = %s AND COALESCE(is_site_admin, FALSE) = FALSE
                """,
                (admin_email_flag,),
                fetch_all=False,
            )

        execute_query(
            """
            UPDATE tenants t
            SET owner_user_id = (
                SELECT id FROM users
                WHERE tenant_id = t.id AND is_admin = TRUE
                ORDER BY id ASC
                LIMIT 1
            )
            WHERE t.owner_user_id IS NULL
              AND EXISTS (SELECT 1 FROM users WHERE tenant_id = t.id);
            """,
            fetch_all=False,
        )

        execute_query(
            """
            CREATE TABLE IF NOT EXISTS work_sessions (
                id SERIAL PRIMARY KEY,
                tenant_id INTEGER NOT NULL REFERENCES tenants(id) ON DELETE CASCADE,
                user_id INTEGER NOT NULL REFERENCES users(id) ON DELETE CASCADE,
                project TEXT NOT NULL DEFAULT '',
                work_date DATE NOT NULL,
                start_time TIME WITHOUT TIME ZONE NOT NULL,
                end_time TIME WITHOUT TIME ZONE,
                hours_worked NUMERIC(10,2),
                notes TEXT NOT NULL DEFAULT '',
                income NUMERIC(12,2),
                expenses NUMERIC(12,2),
                ended_by_user_id INTEGER REFERENCES users(id) ON DELETE SET NULL,
                created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
                updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
            );
            """,
            fetch_all=False,
        )
        _ensure_column(
            "work_sessions",
            "ended_by_user_id",
            "ALTER TABLE work_sessions ADD COLUMN ended_by_user_id INTEGER REFERENCES users(id) ON DELETE SET NULL;",
        )
        execute_query(
            """
            CREATE INDEX IF NOT EXISTS idx_work_sessions_tenant_work_date
            ON work_sessions (tenant_id, work_date DESC);
            """,
            fetch_all=False,
        )
        execute_query(
            """
            CREATE INDEX IF NOT EXISTS idx_work_sessions_tenant_user
            ON work_sessions (tenant_id, user_id);
            """,
            fetch_all=False,
        )

        execute_query(
            """
            CREATE TABLE IF NOT EXISTS work_tasks (
                id SERIAL PRIMARY KEY,
                tenant_id INTEGER NOT NULL REFERENCES tenants(id) ON DELETE CASCADE,
                session_id INTEGER NOT NULL REFERENCES work_sessions(id) ON DELETE CASCADE,
                user_id INTEGER REFERENCES users(id) ON DELETE SET NULL,
                task_text TEXT NOT NULL,
                created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
                updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
            );
            """,
            fetch_all=False,
        )
        _ensure_column(
            "work_tasks",
            "user_id",
            "ALTER TABLE work_tasks ADD COLUMN user_id INTEGER REFERENCES users(id) ON DELETE SET NULL;",
        )
        execute_query(
            """
            CREATE INDEX IF NOT EXISTS idx_work_tasks_session
            ON work_tasks (session_id);
            """,
            fetch_all=False,
        )

        execute_query(
            """
            CREATE TABLE IF NOT EXISTS work_expense_items (
                id SERIAL PRIMARY KEY,
                tenant_id INTEGER NOT NULL REFERENCES tenants(id) ON DELETE CASCADE,
                session_id INTEGER NOT NULL REFERENCES work_sessions(id) ON DELETE CASCADE,
                amount NUMERIC(12,2) NOT NULL,
                description TEXT NOT NULL DEFAULT '',
                is_deductible BOOLEAN NOT NULL DEFAULT TRUE,
                created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
                updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
            );
            """,
            fetch_all=False,
        )
        execute_query(
            """
            CREATE INDEX IF NOT EXISTS idx_work_expense_items_session
            ON work_expense_items (session_id);
            """,
            fetch_all=False,
        )
        _ensure_column(
            "work_expense_items",
            "stripe_charge_id",
            "ALTER TABLE work_expense_items ADD COLUMN stripe_charge_id TEXT;",
        )
        _ensure_column(
            "work_expense_items",
            "source",
            "ALTER TABLE work_expense_items ADD COLUMN source TEXT;",
        )
        _ensure_column(
            "work_expense_items",
            "is_deductible",
            "ALTER TABLE work_expense_items ADD COLUMN is_deductible BOOLEAN NOT NULL DEFAULT TRUE;",
        )
        execute_query(
            """
            CREATE UNIQUE INDEX IF NOT EXISTS idx_work_expense_items_tenant_stripe_charge
            ON work_expense_items (tenant_id, stripe_charge_id)
            WHERE stripe_charge_id IS NOT NULL AND btrim(stripe_charge_id) <> '';
            """,
            fetch_all=False,
        )

        execute_query(
            """
            CREATE TABLE IF NOT EXISTS work_income_items (
                id SERIAL PRIMARY KEY,
                tenant_id INTEGER NOT NULL REFERENCES tenants(id) ON DELETE CASCADE,
                session_id INTEGER NOT NULL REFERENCES work_sessions(id) ON DELETE CASCADE,
                amount NUMERIC(12,2) NOT NULL,
                description TEXT NOT NULL DEFAULT '',
                created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
                updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
            );
            """,
            fetch_all=False,
        )
        execute_query(
            """
            CREATE INDEX IF NOT EXISTS idx_work_income_items_session
            ON work_income_items (session_id);
            """,
            fetch_all=False,
        )
        _ensure_column(
            "work_income_items",
            "fee_amount",
            "ALTER TABLE work_income_items ADD COLUMN fee_amount NUMERIC(12,2);",
        )
        _ensure_column(
            "work_income_items",
            "stripe_charge_id",
            "ALTER TABLE work_income_items ADD COLUMN stripe_charge_id TEXT;",
        )
        _ensure_column(
            "work_income_items",
            "statement_descriptor",
            "ALTER TABLE work_income_items ADD COLUMN statement_descriptor TEXT;",
        )
        _ensure_column(
            "work_income_items",
            "currency",
            "ALTER TABLE work_income_items ADD COLUMN currency TEXT;",
        )
        _ensure_column(
            "work_income_items",
            "customer_email",
            "ALTER TABLE work_income_items ADD COLUMN customer_email TEXT;",
        )
        _ensure_column(
            "work_income_items",
            "stripe_status",
            "ALTER TABLE work_income_items ADD COLUMN stripe_status TEXT;",
        )
        _ensure_column(
            "work_income_items",
            "source",
            "ALTER TABLE work_income_items ADD COLUMN source TEXT;",
        )
        execute_query(
            """
            CREATE UNIQUE INDEX IF NOT EXISTS idx_work_income_items_tenant_stripe_charge
            ON work_income_items (tenant_id, stripe_charge_id)
            WHERE stripe_charge_id IS NOT NULL AND btrim(stripe_charge_id) <> '';
            """,
            fetch_all=False,
        )

        execute_query(
            """
            CREATE TABLE IF NOT EXISTS tenant_invites (
                id SERIAL PRIMARY KEY,
                tenant_id INTEGER NOT NULL REFERENCES tenants(id) ON DELETE CASCADE,
                email TEXT NOT NULL,
                token_hash TEXT NOT NULL UNIQUE,
                invited_by_user_id INTEGER REFERENCES users(id) ON DELETE SET NULL,
                created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
                expires_at TIMESTAMP NOT NULL,
                accepted_at TIMESTAMP,
                revoked_at TIMESTAMP
            );
            """,
            fetch_all=False,
        )
        execute_query(
            """
            CREATE INDEX IF NOT EXISTS idx_tenant_invites_tenant
            ON tenant_invites (tenant_id);
            """,
            fetch_all=False,
        )
        execute_query(
            """
            CREATE UNIQUE INDEX IF NOT EXISTS idx_tenant_invites_one_pending_per_email
            ON tenant_invites (tenant_id, LOWER(TRIM(email)))
            WHERE accepted_at IS NULL AND revoked_at IS NULL;
            """,
            fetch_all=False,
        )

        logger.info("Database initialization (template) completed")
    except Exception as e:
        logger.error("init_db failed: %s", e)
        raise
