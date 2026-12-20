-- Create a new table 'users' with a primary key and columns
CREATE TABLE users (
    id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT check_username_not_empty
        CHECK (LENGTH(TRIM(username)) > 0),

    CONSTRAINT check_email_not_empty
        CHECK (LENGTH(TRIM(email)) > 0)
);


CREATE TABLE categories (
    id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    description TEXT,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT check_category_name_not_empty
        CHECK (LENGTH(TRIM(name)) > 0)
);


CREATE TABLE documents (
    id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    content TEXT NOT NULL,
    user_id INTEGER NOT NULL,
    category_id INTEGER NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_document_user
        FOREIGN KEY (user_id)
        REFERENCES users(id),

    CONSTRAINT fk_document_category
        FOREIGN KEY (category_id)
        REFERENCES categories(id),

    CONSTRAINT check_document_title_not_empty
        CHECK (LENGTH(TRIM(title)) > 0),

    CONSTRAINT check_document_content_not_empty
        CHECK (LENGTH(TRIM(content)) > 0)
);


CREATE TABLE tags (
    id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT chk_tag_name_not_empty
        CHECK (LENGTH(TRIM(name)) > 0)
);

CREATE TABLE document_tags (
    
    document_id INTEGER NOT NULL,
    tag_id INTEGER NOT NULL,

    CONSTRAINT pk_document_tags
        PRIMARY KEY (document_id, tag_id),

    CONSTRAINT fk_document_tags_document
        FOREIGN KEY (document_id)
        REFERENCES documents(id),

    CONSTRAINT fk_document_tags_tag
        FOREIGN KEY (tag_id)
        REFERENCES tags(id)

);