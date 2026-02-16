/*
  # Add student details to responses table

  1. Changes
    - Add `student_department` column
    - Add `student_year` column
    - Add `student_semester` column
    - Add `student_college` column
    - All columns are required (NOT NULL) for new responses
    - Add default empty string for existing records

  2. Security
    - No changes to RLS policies needed
*/

-- Add new columns with default value to support existing rows
ALTER TABLE responses 
ADD COLUMN IF NOT EXISTS student_department text NOT NULL DEFAULT '',
ADD COLUMN IF NOT EXISTS student_year text NOT NULL DEFAULT '',
ADD COLUMN IF NOT EXISTS student_semester text NOT NULL DEFAULT '',
ADD COLUMN IF NOT EXISTS student_college text NOT NULL DEFAULT '';

-- Remove default value for future rows (to enforce explicit value)
ALTER TABLE responses ALTER COLUMN student_department DROP DEFAULT;
ALTER TABLE responses ALTER COLUMN student_year DROP DEFAULT;
ALTER TABLE responses ALTER COLUMN student_semester DROP DEFAULT;
ALTER TABLE responses ALTER COLUMN student_college DROP DEFAULT;
