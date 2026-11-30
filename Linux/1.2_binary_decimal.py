def solve():
    mode = input().strip()
    value = input().strip()

    if mode == "D2B":
        n = int(value)
        print(bin(n)[2:])

    elif mode == "B2D":
        n = int(value, 2)
        print(n)

if __name__ == "__main__":
    solve()
