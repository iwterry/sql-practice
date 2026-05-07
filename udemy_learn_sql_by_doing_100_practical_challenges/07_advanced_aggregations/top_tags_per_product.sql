USE sql_challenges;


DROP TABLE IF EXISTS product_tags;

CREATE TABLE product_tags (
  product_id INT,
  tag VARCHAR(50)
);

INSERT INTO product_tags (product_id, tag) VALUES
(1, 'eco-friendly'),
(1, 'fast-delivery'),
(1, 'new'),
(2, 'refurbished'),
(2, 'best-seller'),
(3, 'handmade');

SELECT * FROM product_tags;

SELECT
	product_id,
	STRING_AGG(tag, ',') AS tags_summary
FROM product_tags
GROUP BY product_id;