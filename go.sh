#!/bin/bash

cargo build --release

./target/release/sqltests 2>&1 | tee /tmp/sqltests.log


