USE sql_challenges;


DROP TABLE IF EXISTS product_reviews;

CREATE TABLE product_reviews (
  review_id INT,
  review_text VARCHAR(255)
);

INSERT INTO product_reviews (review_id, review_text) VALUES
(1, 'Great product!!! Loved it :) *****'),
(2, 'Terrible@service#neveragain'),
(3, 'Ok! But packaging was bad##'),
(4, 'Will buy again!!! 100% worth it'),
(5, 'Worst.... waste of money$$$');

SELECT * FROM product_reviews;

SELECT
	review_id,
	REGEXP_REPLACE(review_text, '[^0-9A-Za-z\.,\? ]', '') AS cleaned_review
FROM product_reviews;

SELECT
	review_id,
	REGEXP_REPLACE(review_text, '[^0-9A-Za-z]+', ' ') AS cleaned_review
FROM product_reviews;