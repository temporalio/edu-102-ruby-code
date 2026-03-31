# frozen_string_literal: true

TASK_QUEUE_NAME = 'pizza-tasks'
WORKFLOW_ID_PREFIX = 'pizza-workflow-order-'

def create_pizza_order
  customer = {
    'customer_id' => 8_675_309,
    'name' => 'Lisa Anderson',
    'email' => 'lisa@example.com',
    'phone' => '555-555-0000'
  }

  address = {
    'line1' => '741 Evergreen Terrace',
    'line2' => 'Apartment 221B',
    'city' => 'Albuquerque',
    'state' => 'NM',
    'postal_code' => '87101'
  }

  pizza1 = { 'description' => 'Large, with mushrooms and onions', 'price' => 1500 }
  pizza2 = { 'description' => 'Small, with pepperoni', 'price' => 1200 }
  pizza3 = { 'description' => 'Medium, with extra cheese', 'price' => 1300 }

  pizzas = [pizza1, pizza2, pizza3]

  {
    'order_number' => 'XD001',
    'customer' => customer,
    'items' => pizzas,
    'is_delivery' => true,
    'address' => address
  }
end
