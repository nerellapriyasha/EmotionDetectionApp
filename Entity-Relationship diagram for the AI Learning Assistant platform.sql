CREATE TABLE Users (
    email VARCHAR(100) PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    password VARCHAR(255) NOT NULL,
    role VARCHAR(20) NOT NULL,
    login_count INT DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE Emotion_Records (
    record_id INT PRIMARY KEY AUTO_INCREMENT,
    email VARCHAR(100),
    field VARCHAR(100),
    input_text TEXT,
    predicted_emotion VARCHAR(50),
    secondary_emotion VARCHAR(50),
    confidence_score FLOAT,
    model_used VARCHAR(20),
    ai_response TEXT,
    response_type VARCHAR(50),
    emotion_scores JSON,
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    csv_logged BOOLEAN DEFAULT FALSE,
    FOREIGN KEY (email) REFERENCES Users(email)
);
