import subprocess
import numpy as np


def main():
    print("Hello from reproducible Python")
    print("NumPy example:", np.arange(5))

    print("\nCalling system program:")
    subprocess.run(["hello"])

if __name__ == "__main__":
    main()
