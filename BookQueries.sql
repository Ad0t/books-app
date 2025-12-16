CREATE TABLE books (
    book_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    author VARCHAR(255) NOT NULL,
    published_date DATE,
    isbn VARCHAR(13) UNIQUE,
    pages INT,
    cover_image_url VARCHAR(255),
    language VARCHAR(50)
)
INSERT INTO books (title, author, published_date, isbn, pages, cover_image_url, language) VALUES
('The Secret Garden', 'Frances Hodgson Burnett', '1911-08-01', '9780140366624', 368, 'http://example.com/cover_sg.jpg', 'English'),
('Pride and Prejudice', 'Jane Austen', '1813-01-28', '9780141439518', 432, 'http://example.com/cover_pp.jpg', 'English'),
('1984', 'George Orwell', '1949-06-08', '9780451524935', 328, 'http://example.com/cover_1984.jpg', 'English'),
('To Kill a Mockingbird', 'Harper Lee', '1960-07-11', '9780061120084', 336, 'http://example.com/cover_tkam.jpg', 'English'),
('One Hundred Years of Solitude', 'Gabriel García Márquez', '1967-05-30', '9780060883287', 417, 'http://example.com/cover_solitude.jpg', 'Spanish'),
('The Great Gatsby', 'F. Scott Fitzgerald', '1925-04-10', '9780743273565', 180, 'http://example.com/cover_tgg.jpg', 'English'),
('Moby Dick', 'Herman Melville', '1851-10-18', '9780142437247', 704, 'http://example.com/cover_md.jpg', 'English'),
('War and Peace', 'Leo Tolstoy', '1869-01-01', '9780140447934', 1225, 'http://example.com/cover_wp.jpg', 'Russian'),
('The Little Prince', 'Antoine de Saint-Exupéry', '1943-04-06', '9780156012195', 96, 'http://example.com/cover_lp.jpg', 'French'),
('The Hitchhiker''s Guide to the Galaxy', 'Douglas Adams', '1979-10-12', '9780345391803', 216, 'http://example.com/cover_hgg.jpg', 'English');
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
SELECT * FROM books;
SELECT * FROM users;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS books;
