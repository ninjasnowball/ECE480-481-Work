# ECE 481 Lab 3

A collection of components implemented in Vivado using SystemVerilog by Noelle Bacarisse

## Description

The purpose of this lab was to implement sequential circuits that require a clock for synchronous function as well as asynchronous functions. The design for the counter will then be implemented in hardware using a tick generator to slow down the counter to be human usable.

## File Structure

### /src

This directory contains the SystemVerilog source files for the register bank, counter, tick generator, and top level Basys3 implementation.

### /sim

This directory contains the self checking testbenchs for all modules.

### /constr

This directory contains the constraints file used to implement the top level code onto the Basys3
