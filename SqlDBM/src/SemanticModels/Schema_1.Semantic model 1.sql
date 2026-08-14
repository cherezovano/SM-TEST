CALL SYSTEM$CREATE_SEMANTIC_VIEW_FROM_YAML('Schema_1', $$
name: Semantic_model_1
tables:
- name: Dim_Order
  base_table:
    table: Dim_Order
  primary_key:
    columns:
    - OrderId
  dimensions:
  - name: OrderNumber
    expr: OrderNumber
    data_type: string
  facts:
  - name: OrderId
    expr: OrderId
    data_type: int
    access_modifier: public_access
$$);