import pandas as pd
from faker import Faker
import random
import datetime
import os

fake = Faker()

num_rows = 2500

# Define parameters
regions = ['North', 'East', 'West', 'South']
# South underperforms, so give it a smaller weight
region_weights = [0.3, 0.3, 0.3, 0.1]

categories = {
    'Electronics': {'price_range': (50, 1000), 'cost_margin': (0.5, 0.7)},
    'Furniture': {'price_range': (20, 500), 'cost_margin': (0.6, 0.8)},
    'Office Supplies': {'price_range': (5, 50), 'cost_margin': (0.3, 0.5)},
    'Clothing': {'price_range': (15, 150), 'cost_margin': (0.4, 0.6)}
}

# Generate dates with Q4 spike
start_date = datetime.date(2023, 1, 1)
end_date = datetime.date(2023, 12, 31)

def random_date_with_q4_spike():
    # 50% chance to be in Q4 (Oct 1 to Dec 31)
    if random.random() < 0.5:
        # Q4
        q4_start = datetime.date(2023, 10, 1)
        days_in_q4 = (end_date - q4_start).days
        return q4_start + datetime.timedelta(days=random.randint(0, days_in_q4))
    else:
        # Q1-Q3
        q3_end = datetime.date(2023, 9, 30)
        days_in_q1_q3 = (q3_end - start_date).days
        return start_date + datetime.timedelta(days=random.randint(0, days_in_q1_q3))

data = []
for i in range(num_rows):
    order_id = f"ORD-{10000 + i}"
    date = random_date_with_q4_spike()
    customer_name = fake.name()
    region = random.choices(regions, weights=region_weights)[0]
    
    category = random.choice(list(categories.keys()))
    price_range = categories[category]['price_range']
    cost_margin = categories[category]['cost_margin']
    
    unit_price = round(random.uniform(*price_range), 2)
    cost = round(unit_price * random.uniform(*cost_margin), 2)
    
    # South underperforms: lower quantity and slight discount/lower margins
    if region == 'South':
        quantity = random.randint(1, 3)
    else:
        quantity = random.randint(1, 10)
        
    profit = round((unit_price - cost) * quantity, 2)
    
    data.append({
        'Order_ID': order_id,
        'Date': date,
        'Customer_Name': customer_name,
        'Region': region,
        'Category': category,
        'Quantity': quantity,
        'Unit_Price': unit_price,
        'Cost': cost,
        'Profit': profit
    })

df = pd.DataFrame(data)

# Ensure data directory exists
os.makedirs('data', exist_ok=True)

# Save to data folder
df.to_csv('data/raw_sales_data.csv', index=False)
print("Data generation complete. File saved to data/raw_sales_data.csv")
