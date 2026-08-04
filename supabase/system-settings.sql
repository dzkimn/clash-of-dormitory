-- ============================================================
-- SYSTEM SETTINGS TABLE & RPC FUNCTIONS
-- Run this script in Supabase SQL Editor
-- ============================================================

-- 1. Create table system_settings if not exists
CREATE TABLE IF NOT EXISTS system_settings (
  key VARCHAR(100) PRIMARY KEY,
  value TEXT NOT NULL,
  updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- Enable RLS
ALTER TABLE system_settings ENABLE ROW LEVEL SECURITY;

-- Allow public read access to system_settings
CREATE POLICY "Allow public read access to system_settings"
  ON system_settings FOR SELECT USING (true);

-- Insert default exam_target_date if not exists (3 days from now default)
INSERT INTO system_settings (key, value)
VALUES ('exam_target_date', (NOW() + INTERVAL '3 days')::text)
ON CONFLICT (key) DO NOTHING;

-- 2. RPC Function: Get System Setting (SECURITY DEFINER)
CREATE OR REPLACE FUNCTION get_system_setting(p_key TEXT)
RETURNS TEXT
LANGUAGE plpgsql
SECURITY DEFINER
AS $$
DECLARE
  v_val TEXT;
BEGIN
  SELECT value INTO v_val FROM system_settings WHERE key = p_key;
  RETURN COALESCE(v_val, '');
END;
$$;

-- 3. RPC Function: Update System Setting (SECURITY DEFINER)
CREATE OR REPLACE FUNCTION update_system_setting(p_key TEXT, p_value TEXT)
RETURNS JSON
LANGUAGE plpgsql
SECURITY DEFINER
AS $$
BEGIN
  INSERT INTO system_settings (key, value, updated_at)
  VALUES (p_key, p_value, NOW())
  ON CONFLICT (key) DO UPDATE
  SET value = EXCLUDED.value, updated_at = NOW();

  RETURN json_build_object(
    'success', true,
    'key', p_key,
    'value', p_value
  );
END;
$$;
