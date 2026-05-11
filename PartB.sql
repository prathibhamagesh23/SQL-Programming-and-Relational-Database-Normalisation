
SELECT authorID, 
       firstname || ' ' || middlename || ' ' || lastname AS fullname
FROM author
WHERE middlename IS NOT NULL;



SELECT a.firstname || ' ' || a.lastname AS author_name, 
       COUNT(wb.bookdescID) AS total_books
FROM author a
JOIN written_by wb ON a.authorID = wb.authorID
WHERE wb.role = 'Author'
GROUP BY a.authorID
ORDER BY total_books DESC;



SELECT p.firstname || ' ' || p.lastname AS name
FROM person p
LEFT JOIN borrow b ON p.personID = b.personID
WHERE b.personID IS NULL;


SELECT firstname || ' ' || lastname AS name 
FROM person
WHERE personID NOT IN (
SELECT personID
FROM borrow
);



SELECT b.bookdescID, b.title, bc.bookID,
       strftime('%d/%m/%Y', br.returndate) AS returndate,
       strftime('%d/%m/%Y', br.duedate) AS duedate
FROM book_copy bc
JOIN book b ON bc.bookdescID = b.bookdescID
JOIN borrow_copy brc ON bc.bookID = brc.bookID
JOIN borrow br ON brc.transactionID = br.transactionID
WHERE b.bookdescID NOT IN (
    SELECT bc2.bookdescID
    FROM book_copy bc2
    JOIN borrow_copy brc2 ON bc2.bookID = brc2.bookID
    JOIN borrow br2 ON brc2.transactionID = br2.transactionID
    WHERE br2.returndate > br2.duedate
)
ORDER BY b.title;



SELECT b.bookdescID, 
             b.title, 
             b.year
FROM book b
WHERE EXISTS (
    SELECT 1
    FROM borrow_copy boc
    JOIN book_copy bc ON boc.bookID = bc.bookID
    WHERE bc.bookdescID = b.bookdescID
    GROUP BY bc.bookdescID
    HAVING COUNT(boc.bookID) > 3
)
ORDER BY b.year DESC;

SELECT b.bookdescID, 
       b.title, 
       b.year
FROM book b
WHERE b.bookdescID IN (
    SELECT bc.bookdescID
    FROM borrow_copy boc
    JOIN book_copy bc ON boc.bookID = bc.bookID
    GROUP BY bc.bookdescID
    HAVING COUNT(boc.bookID) > 3
);


SELECT p.firstname || ' ' || p.lastname AS "borrower name", 
       COUNT(bc.bookID) AS unique_books_borrowed
FROM person p
JOIN borrow b ON p.personID = b.personID
JOIN borrow_copy bc ON b.transactionID = bc.transactionID
GROUP BY p.personID
HAVING COUNT(bc.bookID) = (
    SELECT MAX(borrow_count)
    FROM (
        SELECT COUNT(bc.bookID) AS borrow_count
        FROM person p
        JOIN borrow b ON p.personID = b.personID
        JOIN borrow_copy bc ON b.transactionID = bc.transactionID
        GROUP BY p.personID
    )
);



SELECT a.firstname || ' ' || a.lastname AS FullName
FROM author a
LEFT JOIN written_by wb ON a.authorID = wb.authorID AND wb.role = 'Author'
WHERE wb.authorID IS NULL;


SELECT a.authorID, 
             a.firstname || ' ' || a.lastname AS "Author Name", 
            b.title AS "Book Title"
FROM author a
JOIN written_by wb ON a.authorID = wb.authorID
JOIN book b ON wb.bookdescID = b.bookdescID
WHERE a.authorID IN (
    SELECT a2.authorID
    FROM author a2
    JOIN written_by wb2 ON a2.authorID = wb2.authorID
    JOIN book b2 ON wb2.bookdescID = b2.bookdescID
    WHERE b2.title = 'COMPUTER SCIENCE'
) 
AND b.title != 'COMPUTER SCIENCE';
