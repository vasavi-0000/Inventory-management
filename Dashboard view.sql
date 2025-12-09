CREATE VIEW full_sales_dashboard AS
    SELECT 
        `order number`,
        `transaction type`,
        `purchase method`,
		s.Date,
        `fiscal year`,
        season,
        `fiscal quarter`,
        `fiscal period`,
        `fiscal week`,
        `fiscal day of year`,
        cu.`Cust Key`,
        cu.`Cust Name`,
        cu.`Cust City`,
        cu.`Cust State`,
        cu.`Cust Region`,
        cu.`Cust Gender`,
        cu.`Cust Age`,
        cu.`Age Group`,
        cu.`Loyalty Program`,
        st.`Store Key`,
        st.`Store Name`,
        st.`Store City`,
        st.`Store State`,
        st.`Store Region`,
        st.latitude,
        st.longitude,
        st.`Store Size`,
        st.`Number of Employees`,
        p.product_key,
        p.product_name,
        p.product_family,
        p.product_type,
        p.product_line,
        p.product_group,
        p.price AS product_price,
        pos.sales_quantity,
        pos.sales_amount,
        pos.cost_amount,
        ia.`Quantity on Hand`,
        ia.`Cost Amount` AS inventory_cost,
        uc.`State Code`,
        uc.`State Name`,
        uc.`County Name`
    FROM
        f_sales s
            LEFT JOIN
        `=calendar` c ON s.`Date` = c.`Date`
            LEFT JOIN
        customer cu ON s.`Cust Key` = cu.`Cust Key`
            LEFT JOIN
        d_store st ON s.`Store Key` = st.`Store Key`
            LEFT JOIN
        d_geojson_us_counties uc ON st.`Store State` = uc.`State Name`
            AND st.`Store County` = uc.`County Name`
            LEFT JOIN
        point_of_sale pos ON s.`Order Number` = pos.`order_number`
            LEFT JOIN
        product p ON pos.`product_key` = p.`product_key`
            LEFT JOIN
        f_inventory_adjusted ia ON p.`product_key` = ia.`Product Key`;
        