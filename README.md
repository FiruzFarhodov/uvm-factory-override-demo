# UVM Factory Registration & Override Demo

This repository demonstrates the mechanics of the Universal Verification Methodology (UVM) factory for object instantiation, type overrides, and standard memory allocation patterns.

## Key Features
* **Factory Registration**: Utilizes `uvm_object_utils` macros to register sequence items with the UVM factory.
* **Factory Instantiation**: Replaces direct calls to `new()` with `type_id::create()` for polymorphic flexibility.
* **Type Overriding**: Demonstrates `set_type_override()` to substitute derived object types globally at runtime without modifying instantiating code.
* **Direct vs. Factory Comparison**: Illustrates why direct `new()` construction bypasses factory overrides.

## Class Hierarchy
* `test_dummy`: Base sequence item extending `uvm_sequence_item`.
* `test_dummy2`: Extended sequence item inheriting from `test_dummy`.
* `reg_test`: Test component executing factory overrides and instantiation within `build_phase`.

## Run on EDA Playground
You can run and modify this simulation directly on [EDA Playground](https://www.edaplayground.com/x/XE9x).
