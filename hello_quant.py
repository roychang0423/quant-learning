"""Python 量化学习环境的第一个测试脚本。"""

import sys

import matplotlib
import numpy as np
import pandas as pd


def main() -> None:
    print("Python:", sys.version.split()[0])
    print("NumPy:", np.__version__)
    print("Pandas:", pd.__version__)
    print("Matplotlib:", matplotlib.__version__)
    print("解释器:", sys.executable)

    prices = pd.Series([100, 101, 103, 102, 106], name="price")
    returns = prices.pct_change().dropna()
    print("\n简单收益率：")
    print(returns.round(4))


if __name__ == "__main__":
    main()
