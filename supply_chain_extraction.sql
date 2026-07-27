SELECT * 
FROM datacosupplychaindataset 
LIMIT 10;
SELECT "Order City", "Order Country", "Delivery Status", "Days for shipping (real)"
FROM datacosupplychaindataset
WHERE "Delivery Status" = 'Late delivery'
LIMIT 20;
SELECT "Order Country", COUNT(*) as Total_Late_Orders
FROM datacosupplychaindataset
WHERE "Delivery Status" = 'Late delivery'
GROUP BY "Order Country"
ORDER BY Total_Late_Orders DESC
LIMIT 10;
CREATE TABLE shipping_targets (
    "Target Country" VARCHAR(50),
    "Target Shipping Days" INT
);

INSERT INTO shipping_targets ("Target Country", "Target Shipping Days")
VALUES 
('Estados Unidos', 2),
('Francia', 3),
('Alemania', 3),
('Australia', 5);
SELECT 
    main."Order Country", 
    main."Order City", 
    main."Days for shipping (real)", 
    targets."Target Shipping Days"
FROM datacosupplychaindataset AS main
INNER JOIN shipping_targets AS targets
    ON main."Order Country" = targets."Target Country"
WHERE main."Delivery Status" = 'Late delivery'
LIMIT 15;