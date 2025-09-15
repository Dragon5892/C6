-- قاعدة البيانات للبوت التعليمي الذكي
-- Educational Smart Bot Database
CREATE DATABASE IF NOT EXISTS educational_bot 
CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

USE educational_bot;

-- جدول المديرين (للوصول لوحة التحكم)
CREATE TABLE IF NOT EXISTS admins (
    id INT PRIMARY KEY AUTO_INCREMENT,
    username VARCHAR(50) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    email VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP NULL,
    status ENUM('active', 'inactive') DEFAULT 'active'
);

-- جدول الفرق الدراسية
CREATE TABLE IF NOT EXISTS grades (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL UNIQUE,
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- جدول الفصول الدراسية (الترم)
CREATE TABLE IF NOT EXISTS semesters (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL UNIQUE,
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- جدول الأقسام
CREATE TABLE IF NOT EXISTS departments (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL UNIQUE,
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- جدول الملفات المرفوعة
CREATE TABLE IF NOT EXISTS files (
    id INT PRIMARY KEY AUTO_INCREMENT,
    original_name VARCHAR(255) NOT NULL,
    stored_name VARCHAR(255) NOT NULL UNIQUE,
    file_path VARCHAR(500) NOT NULL,
    file_size BIGINT NOT NULL,
    file_type ENUM('PDF', 'WORD', 'DOC', 'DOCX') NOT NULL,
    mime_type VARCHAR(100),
    text_content LONGTEXT,
    extraction_status ENUM('pending', 'processing', 'completed', 'failed') DEFAULT 'pending',
    extraction_error TEXT NULL,
    uploaded_by INT,
    uploaded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    processed_at TIMESTAMP NULL,
    INDEX idx_file_type (file_type),
    INDEX idx_extraction_status (extraction_status),
    INDEX idx_uploaded_at (uploaded_at),
    FOREIGN KEY (uploaded_by) REFERENCES admins(id) ON DELETE SET NULL
);

-- جدول ربط الملفات بالفرق والأقسام
CREATE TABLE IF NOT EXISTS file_assignments (
    id INT PRIMARY KEY AUTO_INCREMENT,
    file_id INT NOT NULL,
    grade_id INT NOT NULL,
    semester_id INT NOT NULL,
    department_id INT NOT NULL,
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    INDEX idx_file_assignments (file_id, grade_id, semester_id, department_id),
    INDEX idx_grade_semester_dept (grade_id, semester_id, department_id),
    FOREIGN KEY (file_id) REFERENCES files(id) ON DELETE CASCADE,
    FOREIGN KEY (grade_id) REFERENCES grades(id) ON DELETE CASCADE,
    FOREIGN KEY (semester_id) REFERENCES semesters(id) ON DELETE CASCADE,
    FOREIGN KEY (department_id) REFERENCES departments(id) ON DELETE CASCADE,
    UNIQUE KEY unique_file_assignment (file_id, grade_id, semester_id, department_id)
);

-- جدول جلسات المحادثات
CREATE TABLE IF NOT EXISTS chat_sessions (
    id INT PRIMARY KEY AUTO_INCREMENT,
    session_id VARCHAR(255) NOT NULL UNIQUE,
    grade_id INT,
    semester_id INT,
    department_id INT,
    user_ip VARCHAR(45),
    user_agent TEXT,
    started_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_activity TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    total_questions INT DEFAULT 0,
    INDEX idx_session_id (session_id),
    INDEX idx_grade_semester_dept (grade_id, semester_id, department_id),
    INDEX idx_last_activity (last_activity),
    FOREIGN KEY (grade_id) REFERENCES grades(id) ON DELETE SET NULL,
    FOREIGN KEY (semester_id) REFERENCES semesters(id) ON DELETE SET NULL,
    FOREIGN KEY (department_id) REFERENCES departments(id) ON DELETE SET NULL
);

-- جدول المحادثات والأسئلة
CREATE TABLE IF NOT EXISTS conversations (
    id INT PRIMARY KEY AUTO_INCREMENT,
    session_id VARCHAR(255) NOT NULL,
    grade_id INT,
    semester_id INT, 
    department_id INT,
    question TEXT NOT NULL,
    answer LONGTEXT NOT NULL,
    source_type ENUM('BOOK', 'AI', 'HYBRID') NOT NULL,
    source_files JSON NULL,
    confidence_score DECIMAL(3,2) DEFAULT 0.00,
    processing_time_ms INT DEFAULT 0,
    validation_status ENUM('pending', 'validated', 'rejected') DEFAULT 'pending',
    validation_notes TEXT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    INDEX idx_session_conversations (session_id),
    INDEX idx_source_type (source_type),
    INDEX idx_grade_semester_dept (grade_id, semester_id, department_id),
    INDEX idx_created_at (created_at),
    INDEX idx_validation_status (validation_status),
    FOREIGN KEY (grade_id) REFERENCES grades(id) ON DELETE SET NULL,
    FOREIGN KEY (semester_id) REFERENCES semesters(id) ON DELETE SET NULL,
    FOREIGN KEY (department_id) REFERENCES departments(id) ON DELETE SET NULL
);

-- جدول إحصائيات الاستخدام
CREATE TABLE IF NOT EXISTS usage_statistics (
    id INT PRIMARY KEY AUTO_INCREMENT,
    date DATE NOT NULL,
    grade_id INT,
    semester_id INT,
    department_id INT,
    total_questions INT DEFAULT 0,
    book_answers INT DEFAULT 0,
    ai_answers INT DEFAULT 0,
    unique_sessions INT DEFAULT 0,
    avg_response_time_ms DECIMAL(10,2) DEFAULT 0.00,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    INDEX idx_date_stats (date),
    INDEX idx_grade_semester_dept (grade_id, semester_id, department_id),
    FOREIGN KEY (grade_id) REFERENCES grades(id) ON DELETE CASCADE,
    FOREIGN KEY (semester_id) REFERENCES semesters(id) ON DELETE CASCADE,
    FOREIGN KEY (department_id) REFERENCES departments(id) ON DELETE CASCADE,
    UNIQUE KEY unique_daily_stats (date, grade_id, semester_id, department_id)
);

-- جدول سجل العمليات (للأمان والمراقبة)
CREATE TABLE IF NOT EXISTS activity_logs (
    id INT PRIMARY KEY AUTO_INCREMENT,
    admin_id INT NULL,
    action_type ENUM('login', 'logout', 'file_upload', 'file_delete', 'data_add', 'data_edit', 'data_delete', 'conversation_view', 'system_config') NOT NULL,
    description TEXT,
    target_type VARCHAR(50) NULL,
    target_id INT NULL,
    ip_address VARCHAR(45),
    user_agent TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    INDEX idx_admin_logs (admin_id),
    INDEX idx_action_type (action_type),
    INDEX idx_created_at (created_at),
    FOREIGN KEY (admin_id) REFERENCES admins(id) ON DELETE SET NULL
);

-- إدراج بيانات أولية
INSERT IGNORE INTO admins (username, password, email) VALUES 
('admin', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'admin@educational-bot.com');

INSERT IGNORE INTO grades (name, description) VALUES 
('الفرقة الأولى', 'السنة الدراسية الأولى'),
('الفرقة الثانية', 'السنة الدراسية الثانية'),
('الفرقة الثالثة', 'السنة الدراسية الثالثة'),
('الفرقة الرابعة', 'السنة الدراسية الرابعة');

INSERT IGNORE INTO semesters (name, description) VALUES 
('الترم الأول', 'الفصل الدراسي الأول'),
('الترم الثاني', 'الفصل الدراسي الثاني');

INSERT IGNORE INTO departments (name, description) VALUES 
('علوم الحاسب', 'قسم علوم الحاسب والمعلومات'),
('هندسة البرمجيات', 'قسم هندسة البرمجيات'),
('أمن المعلومات', 'قسم أمن المعلومات والشبكات'),
('الذكاء الاصطناعي', 'قسم الذكاء الاصطناعي وعلوم البيانات'),
('نظم المعلومات', 'قسم نظم المعلومات الإدارية');