# Parameterized Priority Encoder - Specification

## 1. Objective

Design a parameterized priority encoder using SystemVerilog.

The encoder selects the lowest-index active request and
generates a one-hot grant output.

## 2. Design Parameters

| Parameter | Default | Supported Values |
|-----------|---------|------------------|
| REQ_WIDTH | 4       | 4, 8             |

## 3. Module Interface

| Signal | Direction | Width     | Description |
|--------|-----------|-----------|-------------|
| req    | Input     | REQ_WIDTH | Request vector |
| grant  | Output    | REQ_WIDTH | One-hot grant |
| valid  | Output    | 1         | Request valid flag |

## 4. Functional Requirements

REQ-01: When req is zero, grant and valid must be zero.

REQ-02: When one request is active, that request must be granted.

REQ-03: When multiple requests are active, the lowest-index
request must be granted.

REQ-04: Grant must always be one-hot or zero.

REQ-05: Valid must be high whenever any request is active.

## 5. Example Truth Table (REQ_WIDTH = 4)

| req  | grant | valid |
|------|-------|-------|
| 0000 | 0000  | 0     |
| 0001 | 0001  | 1     |
| 0010 | 0010  | 1     |
| 0100 | 0100  | 1     |
| 1000 | 1000  | 1     |
| 1010 | 0010  | 1     |
| 1100 | 0100  | 1     |
| 1111 | 0001  | 1     |


