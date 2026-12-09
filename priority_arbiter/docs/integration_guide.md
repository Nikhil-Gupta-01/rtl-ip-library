# Parameterized Priority Encoder - Integration Guide

## 1. Overview

The priority_encoder module is a parameterized combinational
IP block written in SystemVerilog.

It accepts multiple active-high request signals and generates
a one-hot grant for the highest-priority active request.

The lowest-index request has the highest priority.

Supported configurations:
- REQ_WIDTH = 4
- REQ_WIDTH = 8

The module has no clock or reset inputs.

## 2. Module Interface

| Signal | Direction | Width | Description |
|--------|-----------|-------|-------------|
| req | Input | REQ_WIDTH | Active-high request vector |
| grant | Output | REQ_WIDTH | One-hot-or-zero grant vector |
| valid | Output | 1 | Indicates an active request |

Parameter:

| Parameter | Default | Description |
|-----------|---------|-------------|
| REQ_WIDTH | 4 | Number of request inputs |

## 3. Module Instantiation

Example: 4-request configuration

# systemverilog
logic [3:0] req;
logic [3:0] grant;
logic       valid;

priority_encoder #(
    .REQ_WIDTH(4)
) u_priority_encoder (
    .req   (req),
    .grant (grant),
    .valid (valid)
);
